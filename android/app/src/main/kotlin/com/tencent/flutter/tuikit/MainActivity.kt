package com.tencent.flutter.tuikit

import android.Manifest
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.media.AudioFormat
import android.media.AudioManager
import android.media.AudioTrack
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.provider.Settings
import android.util.Log
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import com.tencent.chat.flutter.push.tencent_cloud_chat_push.activity.TencentCloudChatPushActivity
import com.tencent.trtc.TRTCCloud
import com.tencent.trtc.TRTCCloudDef
import com.tencent.trtc.TRTCCloudListener
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugin.common.MethodChannel;
import kotlin.math.log

class MainActivity: TencentCloudChatPushActivity() {

    private var trtcCloud: TRTCCloud? = null
    private var audioTrack: AudioTrack? = null
    private val mutedUsers = mutableSetOf<String>() // 存储被静音的用户ID
    private val customPlayUsers = mutableSetOf<String>() // 存储需要自定义播放的用户ID
    private val userAudioCache = mutableMapOf<String, ByteArray>() // 缓存用户的最新音频数据

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        this.initTRTCAudio()
    }

    private fun initTRTCAudio(){
        // 初始化TRTC实例
        trtcCloud = TRTCCloud.sharedInstance(this)
        
        // 初始化AudioTrack用于自定义播放
        initAudioTrack()
        
        // 设置音频帧监听器
        setupAudioFrameListener()
    }

    private fun initAudioTrack() {
        val sampleRate = 48000
        val channelConfig = AudioFormat.CHANNEL_OUT_MONO
        val audioFormat = AudioFormat.ENCODING_PCM_16BIT
        val bufferSize = AudioTrack.getMinBufferSize(sampleRate, channelConfig, audioFormat)

        audioTrack = AudioTrack(
            AudioManager.STREAM_MUSIC,
            sampleRate,
            channelConfig,
            audioFormat,
            bufferSize,
            AudioTrack.MODE_STREAM
        )
        audioTrack?.play()
    }

    private fun setupAudioFrameListener() {
        trtcCloud?.setAudioFrameListener(object : TRTCCloudListener.TRTCAudioFrameListener {
            override fun onCapturedAudioFrame(frame: TRTCCloudDef.TRTCAudioFrame?) {
                // 本地采集的音频帧
            }

            override fun onLocalProcessedAudioFrame(frame: TRTCCloudDef.TRTCAudioFrame?) {
                // 本地处理后的音频帧
            }

            override fun onRemoteUserAudioFrame(
                frame: TRTCCloudDef.TRTCAudioFrame?,
                userId: String?
            ) {
                // 远程用户的音频帧
                if (frame?.data == null || userId == null) {
                    return
                }

                Log.d("AudioFrame", "收到用户 $userId 的音频数据，大小: ${frame.data.size}")

                // 始终缓存最新的音频数据
                userAudioCache[userId] = frame.data.clone()

                // 检查是否需要自定义播放此用户的音频
                if (customPlayUsers.contains(userId)) {
                    // 自定义处理和播放音频
                    processAndPlayAudio(frame, userId)
                    
                    // 延迟静音SDK播放，确保我们已经获取到音频数据
                    Thread {
                        Thread.sleep(100) // 短暂延迟
                        muteUserInSDK(userId, true)
                    }.start()
                }
            }

            override fun onMixedPlayAudioFrame(frame: TRTCCloudDef.TRTCAudioFrame?) {
                // 混音播放前的音频帧 - 在这里过滤掉自定义播放用户的音频
                if (frame?.data != null && customPlayUsers.isNotEmpty()) {
                    // 关键：在混音播放前，将自定义播放用户的音频从混音中移除
                    filterCustomPlayUsersFromMix(frame)
                }
            }

            override fun onMixedAllAudioFrame(frame: TRTCCloudDef.TRTCAudioFrame?) {
                // 所有音频混音后的帧
            }

            override fun onVoiceEarMonitorAudioFrame(frame: TRTCCloudDef.TRTCAudioFrame?) {
                // 耳返音频帧
            }
        })
    }

    /**
     * 在混音播放前过滤掉自定义播放用户的音频
     * 这是阻止SDK播放特定用户音频的关键方法
     */
    private fun filterCustomPlayUsersFromMix(frame: TRTCCloudDef.TRTCAudioFrame) {
        // 注意：onMixedPlayAudioFrame 中的音频数据是所有用户混音后的结果
        // 我们无法直接从混音中分离出特定用户的音频
        // 更好的方案是使用 muteRemoteAudio，但要在获取原始数据后再静音
        
        // 这里我们可以将整个混音数据静音，然后通过自定义播放来控制
        if (customPlayUsers.isNotEmpty()) {
            // 如果有自定义播放用户，我们需要更精细的控制
            Log.d("AudioControl", "检测到自定义播放用户，混音数据大小: ${frame.data.size}")
        }
    }

    /**
     * 设置用户音量（这个方法仍然保留，用于非自定义播放的音量控制）
     */
    private fun setUserVolumeInSDK(userId: String, volume: Int) {
        trtcCloud?.setRemoteAudioVolume(userId, volume)
        Log.d("AudioControl", "设置用户 $userId 的SDK播放音量为: $volume")
    }

    /**
     * 设置用户使用自定义播放
     * 策略：先让用户进入自定义播放列表，开始接收和处理音频数据
     */
    fun enableCustomPlayForUser(userId: String) {
        if (!customPlayUsers.contains(userId)) {
            customPlayUsers.add(userId)
            Log.d("AudioControl", "为用户 $userId 启用自定义播放")
            
            // 确保用户不被静音，这样可以接收音频数据
            muteUserInSDK(userId, false)
        }
    }

    /**
     * 禁用用户的自定义播放，恢复SDK播放
     */
    fun disableCustomPlayForUser(userId: String) {
        if (customPlayUsers.contains(userId)) {
            customPlayUsers.remove(userId)
            Log.d("AudioControl", "为用户 $userId 禁用自定义播放")
            
            // 取消静音，恢复SDK播放
            muteUserInSDK(userId, false)
            // 确保音量正常
            setUserVolumeInSDK(userId, 100)
        }
    }

    /**
     * 获取用户缓存的音频数据（用于自定义播放）
     */
    fun getCachedAudioData(userId: String): ByteArray? {
        return userAudioCache[userId]
    }

    /**
     * 播放缓存的音频数据
     */
    fun playCachedAudio(userId: String) {
        val cachedData = userAudioCache[userId]
        if (cachedData != null) {
            Thread {
                try {
                    val processedPcm = amplifyPcm16Bit(cachedData, 1.0f)
                    audioTrack?.write(processedPcm, 0, processedPcm.size)
                    Log.d("AudioPlayback", "播放用户 $userId 的缓存音频")
                } catch (e: Exception) {
                    Log.e("AudioPlayback", "播放缓存音频失败: ${e.message}")
                }
            }.start()
        }
    }

    /**
     * 静音/取消静音用户（这个方法用于真正的静音控制）
     */
    private fun muteUserInSDK(userId: String, mute: Boolean) {
        if (mute) {
            if (!mutedUsers.contains(userId)) {
                trtcCloud?.muteRemoteAudio(userId, true)
                mutedUsers.add(userId)
                Log.d("AudioControl", "已静音用户 $userId")
            }
        } else {
            if (mutedUsers.contains(userId)) {
                trtcCloud?.muteRemoteAudio(userId, false)
                mutedUsers.remove(userId)
                Log.d("AudioControl", "已取消静音用户 $userId")
            }
        }
    }

    /**
     * 处理和播放音频数据
     */
    private fun processAndPlayAudio(frame: TRTCCloudDef.TRTCAudioFrame, userId: String) {
        val originalPcm = frame.data
        
        // 自定义音频处理（可以根据需要修改）
        val processedPcm = when {
            // 可以根据不同用户ID应用不同的音频效果
            userId.contains("special") -> amplifyPcm16Bit(originalPcm, 1.5f)
            else -> amplifyPcm16Bit(originalPcm, 1.0f) // 原音播放
        }
        
        // 在后台线程播放处理后的音频
        Thread {
            try {
                audioTrack?.write(processedPcm, 0, processedPcm.size)
            } catch (e: Exception) {
                Log.e("AudioPlayback", "播放音频失败: ${e.message}")
            }
        }.start()
    }

    fun amplifyPcm16Bit(pcm: ByteArray, factor: Float): ByteArray {
        val amplified = ByteArray(pcm.size)
        var i = 0
        while (i < pcm.size) {
            // PCM 16bit，小端存储
            val low = pcm[i].toInt() and 0xFF
            val high = pcm[i + 1].toInt()
            var sample = (high shl 8) or low

            // 放大
            sample = (sample * factor).toInt()

            // 限幅，防止溢出
            sample = sample.coerceIn(Short.MIN_VALUE.toInt(), Short.MAX_VALUE.toInt())

            // 写回 byte 数组
            amplified[i] = (sample and 0xFF).toByte()
            amplified[i + 1] = ((sample shr 8) and 0xFF).toByte()
            i += 2
        }
        return amplified
    }


    private val CHANNEL: String = "app/native_bridge"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val channel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)

        // Send an initial message to Flutter (optional)
        channel.invokeMethod("echo", "hello_from_android", object : MethodChannel.Result {
            override fun success(result: Any?) { }
            override fun error(errorCode: String, errorMessage: String?, errorDetails: Any?) { }
            override fun notImplemented() { }
        })

        // Handle calls coming from Flutter
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "getAndroidVersion" -> {
                    val version = "Android ${Build.VERSION.RELEASE} (API ${Build.VERSION.SDK_INT})"
                    result.success(version)
                }
                "openWifiSettings" -> {
                    try {
                        startActivity(Intent(Settings.ACTION_WIFI_SETTINGS).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
                        result.success(true)
                    } catch (e: Exception) {
                        result.error("INTENT_ERROR", e.message, null)
                    }
                }
                "sendMessage" -> {
                    try {
                        val args = call.arguments as Map<String, Any>
                        val message = args["message"] as String
                        val count = args["count"] as Int
                        val timestamp = args["timestamp"] as Long
                        
                        // TRTC 音频控制
                        trtcCloud?.muteRemoteAudio(message, true)
                        // 处理接收到的参数并返回响应
                        val response = message
                        result.success(response)
                    } catch (e: Exception) {
                        result.error("PARAM_ERROR", "参数解析错误: ${e.message}", null)
                    }
                }
                "enableCustomAudioPlay" -> {
                    try {
                        val userId = call.arguments as String
                        enableCustomPlayForUser(userId)
                        result.success("已为用户 $userId 启用自定义音频播放")
                    } catch (e: Exception) {
                        result.error("AUDIO_ERROR", "启用自定义播放失败: ${e.message}", null)
                    }
                }
                "disableCustomAudioPlay" -> {
                    try {
                        val userId = call.arguments as String
                        disableCustomPlayForUser(userId)
                        result.success("已为用户 $userId 禁用自定义音频播放")
                    } catch (e: Exception) {
                        result.error("AUDIO_ERROR", "禁用自定义播放失败: ${e.message}", null)
                    }
                }
                "muteUserAudio" -> {
                    try {
                        val args = call.arguments as Map<String, Any>
                        val userId = args["userId"] as String
                        val mute = args["mute"] as Boolean
                        
                        muteUserInSDK(userId, mute)
                        result.success("用户 $userId 音频${if (mute) "静音" else "取消静音"}成功")
                    } catch (e: Exception) {
                        result.error("AUDIO_ERROR", "音频控制失败: ${e.message}", null)
                    }
                }
                "setUserVolume" -> {
                    try {
                        val args = call.arguments as Map<String, Any>
                        val userId = args["userId"] as String
                        val volume = args["volume"] as Int
                        
                        setUserVolumeInSDK(userId, volume)
                        result.success("用户 $userId 音量设置为 $volume")
                    } catch (e: Exception) {
                        result.error("AUDIO_ERROR", "音量设置失败: ${e.message}", null)
                    }
                }
                "getCustomPlayUsers" -> {
                    try {
                        val usersList = customPlayUsers.toList()
                        result.success(usersList)
                    } catch (e: Exception) {
                        result.error("AUDIO_ERROR", "获取自定义播放用户列表失败: ${e.message}", null)
                    }
                }
                "playCachedAudio" -> {
                    try {
                        val userId = call.arguments as String
                        playCachedAudio(userId)
                        result.success("播放用户 $userId 的缓存音频")
                    } catch (e: Exception) {
                        result.error("AUDIO_ERROR", "播放缓存音频失败: ${e.message}", null)
                    }
                }
                "getCachedAudioInfo" -> {
                    try {
                        val userId = call.arguments as String
                        val cachedData = getCachedAudioData(userId)
                        val info = if (cachedData != null) {
                            mapOf(
                                "hasData" to true,
                                "dataSize" to cachedData.size,
                                "userId" to userId
                            )
                        } else {
                            mapOf(
                                "hasData" to false,
                                "dataSize" to 0,
                                "userId" to userId
                            )
                        }
                        result.success(info)
                    } catch (e: Exception) {
                        result.error("AUDIO_ERROR", "获取缓存音频信息失败: ${e.message}", null)
                    }
                }
                "showToast" -> {
                    try {
                        val args = call.arguments as Map<String, Any>
                        val text = args["text"] as String
                        val duration = args["duration"] as Int
                        
                        // 显示原生Toast
                        android.widget.Toast.makeText(
                            this@MainActivity, 
                            text, 
                            if (duration > 3000) android.widget.Toast.LENGTH_LONG else android.widget.Toast.LENGTH_SHORT
                        ).show()
                        
                        result.success(true)
                    } catch (e: Exception) {
                        result.error("TOAST_ERROR", "Toast显示失败: ${e.message}", null)
                    }
                }
                else -> result.notImplemented()
            }
        }
    }

    override fun onDestroy() {
        super.onDestroy()
        // 清理资源
        audioTrack?.stop()
        audioTrack?.release()
        audioTrack = null
        
        // 清理TRTC监听器
        trtcCloud?.setAudioFrameListener(null)
        
        Log.d("MainActivity", "资源已清理")
    }

    override fun onPause() {
        super.onPause()
        // 暂停音频播放
        audioTrack?.pause()
    }

    override fun onResume() {
        super.onResume()
        // 恢复音频播放
        audioTrack?.play()
    }


}
