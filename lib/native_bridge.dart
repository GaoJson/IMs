import 'dart:async';

import 'package:flutter/services.dart';

class NativeBridge {
  NativeBridge._internal();

  static final NativeBridge instance = NativeBridge._internal();

  static const MethodChannel _channel = MethodChannel('app/native_bridge');

  bool _initialized = false;

  void initialize() {
    if (_initialized) return;
    _initialized = true;

    _channel.setMethodCallHandler(_handleMethodCall);
  }

  Future<dynamic> _handleMethodCall(MethodCall call) async {
    switch (call.method) {
      case 'ping':
        return 'pong_from_dart';
      case 'echo':
        return call.arguments;
      case 'getAppInfo':
        return {
          'name': 'QQLink',
          'platform': 'flutter',
        };
      default:
        throw PlatformException(
          code: 'METHOD_NOT_IMPLEMENTED',
          message: 'No such method: ${call.method}',
        );
    }
  }

  // Dart -> Android calls
  static Future<String> getAndroidVersion() async {
    final result = await _channel.invokeMethod<String>('getAndroidVersion');
    return result ?? 'unknown';
  }

  static Future<bool> openWifiSettings() async {
    final ok = await _channel.invokeMethod<bool>('openWifiSettings');
    return ok ?? false;
  }

  // 带参数传递的方法示例
  static Future<String> sendMessageToAndroid(String message, int count) async {
    final result = await _channel.invokeMethod<String>('sendMessage', {
      'message': message,
      'count': count,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    });
    return result ?? 'no_response';
  }

  static Future<bool> showToast(String text, int duration) async {
    final result = await _channel.invokeMethod<bool>('showToast', {
      'text': text,
      'duration': duration,
    });
    return result ?? false;
  }

  // 更多 Android 功能
  static Future<String> getDeviceInfo() async {
    final result = await _channel.invokeMethod<String>('getDeviceInfo');
    return result ?? 'unknown';
  }

  static Future<bool> openAppSettings() async {
    final result = await _channel.invokeMethod<bool>('openAppSettings');
    return result ?? false;
  }

  static Future<bool> requestPermission(String permission) async {
    final result = await _channel.invokeMethod<bool>('requestPermission', {
      'permission': permission,
    });
    return result ?? false;
  }

  static Future<bool> startTrtcCall(String userId, bool isVideoCall) async {
    final result = await _channel.invokeMethod<bool>('startTrtcCall', {
      'userId': userId,
      'isVideoCall': isVideoCall,
    });
    return result ?? false;
  }
}


