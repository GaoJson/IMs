import 'package:flutter/services.dart';

/// TRTC音频控制示例类
/// 展示如何在Flutter中控制Android端的自定义音频播放
class AudioControlExample {
  static const MethodChannel _channel = MethodChannel('app/native_bridge');

  /// 为指定用户启用自定义音频播放
  /// [userId] 用户ID
  static Future<String?> enableCustomAudioPlay(String userId) async {
    try {
      final result = await _channel.invokeMethod('enableCustomAudioPlay', userId);
      print('启用自定义播放结果: $result');
      return result;
    } on PlatformException catch (e) {
      print('启用自定义播放失败: ${e.message}');
      return null;
    }
  }

  /// 为指定用户禁用自定义音频播放，恢复SDK默认播放
  /// [userId] 用户ID
  static Future<String?> disableCustomAudioPlay(String userId) async {
    try {
      final result = await _channel.invokeMethod('disableCustomAudioPlay', userId);
      print('禁用自定义播放结果: $result');
      return result;
    } on PlatformException catch (e) {
      print('禁用自定义播放失败: ${e.message}');
      return null;
    }
  }

  /// 静音或取消静音指定用户的音频
  /// [userId] 用户ID
  /// [mute] true为静音，false为取消静音
  static Future<String?> muteUserAudio(String userId, bool mute) async {
    try {
      final result = await _channel.invokeMethod('muteUserAudio', {
        'userId': userId,
        'mute': mute,
      });
      print('音频控制结果: $result');
      return result;
    } on PlatformException catch (e) {
      print('音频控制失败: ${e.message}');
      return null;
    }
  }

  /// 获取当前使用自定义播放的用户列表
  static Future<List<String>?> getCustomPlayUsers() async {
    try {
      final result = await _channel.invokeMethod('getCustomPlayUsers');
      if (result is List) {
        return result.cast<String>();
      }
      return [];
    } on PlatformException catch (e) {
      print('获取自定义播放用户列表失败: ${e.message}');
      return null;
    }
  }

  /// 设置用户的播放音量（0-100）
  /// [userId] 用户ID
  /// [volume] 音量大小，0为静音，100为最大音量
  static Future<String?> setUserVolume(String userId, int volume) async {
    try {
      final result = await _channel.invokeMethod('setUserVolume', {
        'userId': userId,
        'volume': volume.clamp(0, 100), // 确保音量在0-100范围内
      });
      print('音量设置结果: $result');
      return result;
    } on PlatformException catch (e) {
      print('音量设置失败: ${e.message}');
      return null;
    }
  }

  /// 播放用户的缓存音频数据
  /// [userId] 用户ID
  static Future<String?> playCachedAudio(String userId) async {
    try {
      final result = await _channel.invokeMethod('playCachedAudio', userId);
      print('播放缓存音频结果: $result');
      return result;
    } on PlatformException catch (e) {
      print('播放缓存音频失败: ${e.message}');
      return null;
    }
  }

  /// 获取用户缓存音频信息
  /// [userId] 用户ID
  static Future<Map<String, dynamic>?> getCachedAudioInfo(String userId) async {
    try {
      final result = await _channel.invokeMethod('getCachedAudioInfo', userId);
      if (result is Map) {
        return result.cast<String, dynamic>();
      }
      return null;
    } on PlatformException catch (e) {
      print('获取缓存音频信息失败: ${e.message}');
      return null;
    }
  }

  /// 使用示例 - 解决音频数据为0的问题
  static Future<void> example() async {
    const String targetUserId = "user123";
    
    print("=== TRTC音频控制示例（解决音频数据为0的问题）===");
    
    // 1. 启用自定义播放（现在会缓存音频数据）
    await enableCustomAudioPlay(targetUserId);
    print("已为用户 $targetUserId 启用自定义播放");
    
    // 2. 等待一段时间让音频数据被缓存
    await Future.delayed(const Duration(seconds: 3));
    
    // 3. 检查缓存的音频数据
    final audioInfo = await getCachedAudioInfo(targetUserId);
    print("缓存音频信息: $audioInfo");
    
    // 4. 播放缓存的音频数据
    if (audioInfo?['hasData'] == true) {
      print("播放缓存的音频数据...");
      await playCachedAudio(targetUserId);
    } else {
      print("没有缓存的音频数据");
    }
    
    // 5. 现在可以安全地静音SDK播放，因为我们已经有了缓存数据
    await muteUserAudio(targetUserId, true);
    print("已静音SDK播放，但仍可播放缓存数据");
    
    // 6. 继续播放缓存数据的示例
    for (int i = 0; i < 5; i++) {
      await Future.delayed(const Duration(seconds: 2));
      await playCachedAudio(targetUserId);
      print("播放第 ${i + 1} 次缓存音频");
    }
    
    // 7. 恢复正常播放
    await disableCustomAudioPlay(targetUserId);
    print("已恢复SDK播放");
    
    // 8. 高级用法：音量渐变效果
    print("=== 音量渐变效果 ===");
    await enableCustomAudioPlay(targetUserId);
    await Future.delayed(const Duration(seconds: 2)); // 等待缓存数据
    
    // 渐变静音
    for (int volume = 100; volume >= 0; volume -= 20) {
      await setUserVolume(targetUserId, volume);
      await playCachedAudio(targetUserId);
      print("音量: $volume%");
      await Future.delayed(const Duration(seconds: 1));
    }
    
    // 渐变恢复
    for (int volume = 0; volume <= 100; volume += 20) {
      await setUserVolume(targetUserId, volume);
      await playCachedAudio(targetUserId);
      print("音量: $volume%");
      await Future.delayed(const Duration(seconds: 1));
    }
  }

  /// 简化的使用方法
  static Future<void> simpleExample() async {
    const String userId = "user456";
    
    // 步骤1: 启用自定义播放
    await enableCustomAudioPlay(userId);
    
    // 步骤2: 等待音频数据缓存
    await Future.delayed(const Duration(seconds: 2));
    
    // 步骤3: 静音SDK播放
    await muteUserAudio(userId, true);
    
    // 步骤4: 使用缓存数据播放
    await playCachedAudio(userId);
    
    print("✅ 成功实现：获取音频数据 + 阻止SDK播放 + 自定义播放");
  }
}
