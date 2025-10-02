import 'dart:async';
import 'dart:convert';
import 'dart:developer' as dev;
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:getuiflut/getuiflut.dart';
import 'package:common/common.dart';
import 'package:permission_handler/permission_handler.dart';

// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:google_api_availability/google_api_availability.dart';
// import 'firebase_options.dart';

enum PushType { getui, fcm }

const appID = 'RJqbgVzDpV8tQZ5pnxogcA';
const appKey = 'uzuUN2KZI09pJbA4j6Hzk9';
const appSecret = '3gpweFzxV76T5DwDS6jcuA';

abstract final class PushController {
  static PushType pushType = PushType.getui;

  static void init({PushType type = PushType.getui}) {
    pushType = type;
    // if (pushType == PushType.getui) {
    try {
      GetuiPushController()._addEventHandler();
    } catch (e) {
      Logger.print('error....$e');
    }
    // 异步初始化，避免阻塞
    GetuiPushController()._initializeAsync();
    // }
  }

  static void push(String? token) {
    GetuiPushController().updateIosToken(voipToken: token);
  }

  static void Function(Map<String, dynamic> message)? routeHander;

  static Future<String> get cid {
    return Getuiflut.getClientId;
  }

  static void startGetuiBackgroundIsolate(
      void Function(Map<String, dynamic> message) onMessage,
      {void Function(Map<String, dynamic>)? onIosMessage}) {
    GetuiPushController()
        .startBackgroundMessage(onMessage, onIosMessage: onIosMessage);
  }

  static void login(String alias,
      {void Function(String token)? onTokenRefresh}) async {
    assert((pushType == PushType.fcm && onTokenRefresh != null) ||
        (pushType == PushType.getui && alias.isNotEmpty));

    if (pushType == PushType.getui) {
      GetuiPushController()._login(alias);
    } else {
      // FCMPushController()._initialize().then((_) {
      //   FCMPushController()._getToken().then((token) => onTokenRefresh!(token));
      //   FCMPushController()._listenToTokenRefresh((token) => onTokenRefresh);
      // });
    }
  }

  static void logout() {
    if (pushType == PushType.getui) {
      GetuiPushController()._logout();
    } else {
      // FCMPushController()._deleteToken();
    }
  }

  static void setBadge(int badge) {
    if (pushType == PushType.getui) {
      GetuiPushController()._setBadge(badge);
    }
  }

  static void resetBadge() {
    if (pushType == PushType.getui) {
      GetuiPushController()._resetBadge();
    }
  }
}

class GetuiPushController {
  static final GetuiPushController _instance = GetuiPushController._();
  factory GetuiPushController() => _instance;

  GetuiPushController._();

  /// 异步初始化方法，避免阻塞控制器初始化
  Future<void> _initializeAsync() async {
    // 等待一小段时间，确保权限控制器已经开始工作
    // await Future.delayed(const Duration(milliseconds: 150));
    await _initialize();
  }

  Future<void> _initialize() async {
    try {
      final p = FlutterLocalNotificationsPlugin();
      final impl = p.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      if (impl != null) {
        if (await impl.requestNotificationsPermission() != true) {
          await Permission.notification.request();
        }
      } else {
        await Permission.notification.request();
      }

      await Getuiflut.initGetuiSdk;
    } catch (e) {
      Logger.print('Error initializing Getui SDK: $e');
    }
    return;
  }

  void _addEventHandler() {
    if (Platform.isIOS) {
      Getuiflut().startSdk(
        appId: appID,
        appKey: appKey,
        appSecret: appSecret,
      );
      // Getuiflut().runBackgroundEnable(1);
    }

    Getuiflut().addEventHandler(
      onReceiveClientId: (String message) async {
        Logger.print("flutter onReceiveClientId: $message");
      },
      onRegisterDeviceToken: (String message) async {
        dev.log("flutter onRegisterDeviceToken: $message");
        // Getuiflut().registerDeviceToken(message);
      },
      onReceivePayload: (Map<String, dynamic> message) async {
        onMessageFn?.call(message);
      },
      onReceiveNotificationResponse: (Map<String, dynamic> message) async {
        Logger.print("flutter onReceiveNotificationResponse: $message");
        PushController.routeHander?.call(message);
        dev.log("flutter onReceiveNotificationResponse: $message");
      },
      onAppLinkPayload: (String message) async {
        Logger.print("flutter onAppLinkPayload: $message");
      },
      onReceiveOnlineState: (String online) async {
        Logger.print("flutter onReceiveOnlineState: $online");
      },
      onPushModeResult: (Map<String, dynamic> message) async {
        Logger.print("flutter onPushModeResult: $message");
      },
      onSetTagResult: (Map<String, dynamic> message) async {
        Logger.print("flutter onSetTagResult: $message");
      },
      onAliasResult: (Map<String, dynamic> message) async {
        Logger.print("flutter onAliasResult: $message");
      },
      onQueryTagResult: (Map<String, dynamic> message) async {
        Logger.print("flutter onQueryTagResult: $message");
      },
      onWillPresentNotification: (Map<String, dynamic> message) async {
        onMessageFn?.call(message);
        Logger.print("flutter onWillPresentNotification: $message");
      },
      onOpenSettingsForNotification: (Map<String, dynamic> message) async {},
      onGrantAuthorization: (String granted) async {},
      onReceiveMessageData: (Map<String, dynamic> event) async {
        Logger.print("flutter onReceiveMessageData: $event");
      },
      onNotificationMessageArrived: (Map<String, dynamic> event) async {
        onMessageFn?.call(event);
        Logger.print("flutter: $event");
      },
      onNotificationMessageClicked: (Map<String, dynamic> event) async {
        Logger.print("onNotificationMessageClicked: $event");
        PushController.routeHander?.call(event);
      },
      onTransmitUserMessageReceive: (Map<String, dynamic> event) async {
        Logger.print("flutter: $event");
      },
      onLiveActivityResult: (Map<String, dynamic> event) async {
        // Logger.print("flutter: $event");
      },
      onRegisterPushToStartTokenResult: (Map<String, dynamic> event) async {
        // Logger.print("flutter: $event");
      },
    );
  }

  Future<void> _login(String uid) async {
    Getuiflut().bindAlias(uid, 'openim');
    final token = await FlutterCallkitIncoming.getDevicePushTokenVoIP();
    updateIosToken(voipToken: token);
    Logger.print(
        'login user ID: $uid,Getuiflut-> client id: ${await Getuiflut.getClientId}');
  }

  String? token;
  void updateIosToken({String? voipToken}) async {
    if (defaultTargetPlatform != TargetPlatform.iOS) return;

    token = voipToken ?? token;
    token ??= await FlutterCallkitIncoming.getDevicePushTokenVoIP();
    if (DataSp.userID != null && token != null && token!.isNotEmpty) {
      Apis.updateIosPushToken(token!);
    }
  }

  void _logout() {
    Getuiflut().unbindAlias(DataSp.userID!, 'openim', true);
  }

  void _setBadge(int badge) {
    Getuiflut().setBadge(badge);
  }

  void _resetBadge() {
    Getuiflut().resetBadge();
  }

  void Function(Map<String, dynamic>)? onMessageFn;
  void startBackgroundMessage(void Function(Map<String, dynamic>) onMessage,
      {void Function(Map<String, dynamic>)? onIosMessage}) async {
    onMessageFn = onIosMessage;
    Getuiflut.startBackgroundMessage(onMessage);
  }
}

// class FCMPushController {
//   static final FCMPushController _instance = FCMPushController._internal();
//   factory FCMPushController() => _instance;
//
//   FCMPushController._internal();
//
//   Future<void> _initialize() async {
//     GooglePlayServicesAvailability? availability = GooglePlayServicesAvailability.success;
//     if (Platform.isAndroid) {
//       availability = await GoogleApiAvailability.instance.checkGooglePlayServicesAvailability();
//     }
//     if (availability != GooglePlayServicesAvailability.serviceInvalid) {
//       await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
//     } else {
//       Logger.print('Google Play Services are not available');
//       return;
//     }
//
//     await _requestPermission();
//
//     _configureForegroundNotification();
//
//     _configureBackgroundNotification();
//
//     return;
//   }
//
//   Future<void> _requestPermission() async {
//     NotificationSettings settings = await FirebaseMessaging.instance.requestPermission();
//     print('User granted permission: ${settings.authorizationStatus}');
//   }
//
//   void _configureForegroundNotification() {
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
//       print('Foreground notification received: ${message.notification?.title}');
//
//       if (message.notification != null) {}
//     });
//   }
//
//   void _configureBackgroundNotification() {
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       print('App opened from background: ${message.notification?.title}');
//     });
//
//     FirebaseMessaging.instance.getInitialMessage().then((RemoteMessage? message) {
//       if (message != null) {
//         print('App opened from terminated state: ${message.notification?.title}');
//       }
//     });
//   }
//
//   Future<String> _getToken() async {
//     final token = await FirebaseMessaging.instance.getToken();
//     Logger.print("FCM Token: $token");
//
//     if (token == null) {
//       throw Exception('FCM Token is null');
//     }
//
//     return token;
//   }
//
//   Future<void> _deleteToken() {
//     return FirebaseMessaging.instance.deleteToken();
//   }
//
//   void _listenToTokenRefresh(void Function(String token) onTokenRefresh) {
//     FirebaseMessaging.instance.onTokenRefresh.listen((String newToken) {
//       print("FCM Token refreshed: $newToken");
//       onTokenRefresh(newToken);
//     });
//   }
// }

final class OfflineMessagePayload {
  final OfflineMessageType type;
  final String? faceUrl;
  final String? sender;
  final String? userId;
  final String? groupId;
  final String? roomId;
  final int? sessionType;
  final Map? extra;
  final dynamic data;
  final int? deadTime;
  // audio, video
  final String? mediaType;

  String get id => userId ?? groupId ?? '';

  final String? callEvent;

  OfflineMessagePayload({
    required this.type,
    required this.faceUrl,
    required this.sender,
    required this.userId,
    required this.groupId,
    required this.sessionType,
    this.deadTime,
    this.data,
    this.extra,
    this.callEvent,
    this.roomId,
    this.mediaType,
  });

  factory OfflineMessagePayload.fromJson(Map json) {
    return OfflineMessagePayload(
      type: OfflineMessageType.from(json['type']) ?? OfflineMessageType.none,
      faceUrl: json['faceUrl'],
      sender: json['sender'],
      userId: json['userId'],
      groupId: json['groupId'],
      callEvent: json['callEvent'],
      sessionType: json['sessionType'],
      data: json['data'],
      roomId: json['roomId'],
      extra: json['extra'],
      deadTime: json['deadTime'],
      mediaType: json['mediaType'],
    );
  }

  String get payload {
    return jsonEncode({
      "extra": extra,
      "sender": sender,
      'type': type.type,
      'faceUrl': faceUrl,
      'userId': userId,
      'groupId': groupId,
      'callEvent': callEvent,
      'roomId': roomId,
      'sessionType': sessionType,
      'data': data,
      'deadTime': deadTime,
      'mediaType': mediaType,
    });
  }
}

final class ReceiverData {
  ReceiverData({this.receiveUserId});
  final String? receiveUserId;

  factory ReceiverData.fromJson(Map json) {
    return ReceiverData(
      receiveUserId: json['receiveUserId'],
    );
  }

  Map toJson() {
    return {
      'receiveUserId': receiveUserId,
    };
  }
}

enum OfflineMessageType {
  none(""),
  mesesage("message"),
  call("call"),
  ;

  const OfflineMessageType(this.type);
  final String type;

  static OfflineMessageType? from(String? type) {
    return values.firstWhereOrNull((e) => e.type == type);
  }
}
