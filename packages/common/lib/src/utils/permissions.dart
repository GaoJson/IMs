import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:common/common.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:sprintf/sprintf.dart';

class Permissions {
  Permissions._();

  static Future<bool> checkSystemAlertWindow() async {
    return Permission.systemAlertWindow.isGranted;
  }

  static Future<bool> checkStorage() async {
    if (!Platform.isAndroid) {
      return await Permission.storage.isGranted;
    }

    final androidInfo = await DeviceInfoPlugin().androidInfo;
    if (androidInfo.version.sdkInt > 32) {
      // Android 13+ 需要检查photos权限来保存到相册
      return await Permission.photos.isGranted;
    }

    return await Permission.storage.isGranted;
  }

  static void camera(Function()? onGranted) async {
    if (await Permission.camera.request().isGranted) {
      onGranted?.call();
    }
    if (await Permission.camera.isPermanentlyDenied ||
        await Permission.camera.isDenied) {
      _showPermissionDeniedDialog(Permission.camera.title);
    }
  }

  static Future<void> storageFiles(Function()? onGranted) async {
    if (!Platform.isAndroid) {
      if (await Permission.storage.request().isGranted) {
        onGranted?.call();
      }
      return;
    }
    final androidInfo = await DeviceInfoPlugin().androidInfo;
    if (androidInfo.version.sdkInt > 32) {
      onGranted?.call();
      return;
    }

    List<Permission> permissions;

    if (androidInfo.version.sdkInt <= 32) {
      permissions = [Permission.storage];
    } else {
      permissions = [
        Permission.photos,
        Permission.videos,
        Permission.audio,
      ];
    }
    final all = await permissions.request();
    if (all.values.any((e) => e.isGranted)) {
      onGranted?.call();
    } else {
      if (all.values.any((e) => e.isPermanentlyDenied || e.isDenied)) {
        _showPermissionDeniedDialog(permissions.first.title);
      }
    }
  }

  static Future<void> storage(Function()? onGranted) async {
    return storageFiles(onGranted);
    // if (!Platform.isAndroid) {
    //   if (await Permission.storage.request().isGranted) {
    //     onGranted?.call();
    //   }
    // } else {
    //   final androidInfo = await DeviceInfoPlugin().androidInfo;
    //   if (androidInfo.version.sdkInt > 32) {
    //     onGranted?.call();
    //     return;
    //   }

    //   late Permission permisson;

    //   if (androidInfo.version.sdkInt <= 32) {
    //     permisson = Permission.storage;
    //   } else {
    //     permisson = Permission.manageExternalStorage;
    //   }
    //   if (await permisson.request().isGranted) {
    //     onGranted?.call();
    //   }
    //   if (await permisson.isPermanentlyDenied || await permisson.isDenied) {
    //     _showPermissionDeniedDialog(permisson.title);
    //   }
    // }
  }

  static void manageExternalStorage(Function()? onGranted) async {
    if (await Permission.manageExternalStorage.request().isGranted) {
      onGranted?.call();
    }
    if (await Permission.storage.isPermanentlyDenied ||
        await Permission.storage.isDenied) {
      _showPermissionDeniedDialog(Permission.storage.title);
    }
  }

  static Future<void> microphone(Function()? onGranted) async {
    if (await Permission.microphone.request().isGranted) {
      onGranted?.call();
    }
    if (await Permission.microphone.isPermanentlyDenied ||
        await Permission.microphone.isDenied) {
      _showPermissionDeniedDialog(Permission.microphone.title);
    }
  }

  static void location(Function()? onGranted) async {
    if (await Permission.location.request().isGranted) {
      onGranted?.call();
    }
    if (await Permission.location.isPermanentlyDenied ||
        await Permission.location.isDenied) {
      _showPermissionDeniedDialog(Permission.location.title);
    }
  }

  static void speech(Function()? onGranted) async {
    if (await Permission.speech.request().isGranted) {
      onGranted?.call();
    }
    if (await Permission.speech.isPermanentlyDenied ||
        await Permission.speech.isDenied) {
      _showPermissionDeniedDialog(Permission.speech.title);
    }
  }

  static Future<void> photos(Function()? onGranted) async {
    if (Platform.isAndroid) {
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      if (androidInfo.version.sdkInt <= 32) {
        storage(onGranted);
      } else {
        try {
          final PermissionState ps =
              await PhotoManager.requestPermissionExtend();
          Logger.print('photos request 002 :$ps');
          if (ps.isAuth || ps.hasAccess) {
            onGranted?.call();
          } else {
            _showPermissionDeniedDialog(Permission.photos.title);
          }

          // final info = await DeviceInfoPlugin().androidInfo;
          // if (info.version.sdkInt >= 34) {
          //   // Android 14+：不判断 limited，直接唤起系统面板，用户可追加选择/切换为“允许所有”
          //   await PhotoManager.presentLimited();
          // }
        } catch (e) {
          Logger.print('e:$e');
        }

        // if (await Permission.photos.request().isGranted) {
        //   onGranted?.call();
        // }
        // if (await Permission.photos.isPermanentlyDenied ||
        //     await Permission.photos.isDenied) {
        //   _showPermissionDeniedDialog(Permission.photos.title);
        // }
      }
    } else {
      final p = await Permission.photos.request();
      if (p.isGranted || p.isLimited) {
        onGranted?.call();
      }
      if (await Permission.photos.isPermanentlyDenied ||
          await Permission.photos.isDenied) {
        _showPermissionDeniedDialog(Permission.photos.title);
      }
    }
  }

  static Future<bool> notification() async {
    if (await Permission.notification.request().isGranted) {
      return true;
    }
    if (await Permission.notification.isPermanentlyDenied ||
        await Permission.notification.isDenied) {
      _showPermissionDeniedDialog(Permission.notification.title);
    }

    return false;
  }

  static void ignoreBatteryOptimizations(Function()? onGranted) async {
    if (await Permission.ignoreBatteryOptimizations.request().isGranted) {
      onGranted?.call();
    }
    if (await Permission.ignoreBatteryOptimizations.isPermanentlyDenied) {}
  }

  static void cameraAndMicrophone(Function()? onGranted) async {
    final permissions = [
      Permission.camera,
      Permission.microphone,
    ];
    bool isAllGranted = true;
    var msg = '';

    for (var permission in permissions) {
      final state = await permission.request();
      isAllGranted = isAllGranted && state.isGranted;
      if (!state.isGranted) {
        msg += '${permission.title}、';
      }
    }
    if (isAllGranted) {
      onGranted?.call();
    } else {
      msg = msg.substring(0, msg.length - 1);
      _showPermissionDeniedDialog(msg);
    }
  }

  static Future<bool> media() async {
    final permissions = [
      Permission.camera,
      Permission.microphone,
    ];
    if (Platform.isAndroid) {
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      if (androidInfo.version.sdkInt <= 32) {
        permissions.add(Permission.storage);
      } else {
        permissions.add(Permission.photos);
      }
    } else {
      permissions.add(Permission.photos);
    }

    bool isAllGranted = true;
    var msg = '';

    for (var permission in permissions) {
      final state = await permission.request();
      isAllGranted = isAllGranted && state.isGranted;
      if (!state.isGranted) {
        msg += '${permission.title}、';
      }
    }

    if (!isAllGranted) {
      msg = msg.substring(0, msg.length - 1);
      _showPermissionDeniedDialog(msg);
    }

    return isAllGranted;
  }

  static void storageAndMicrophone(Function()? onGranted) async {
    final permissions = [
      Permission.microphone,
    ];

    if (defaultTargetPlatform == TargetPlatform.android) {
      final androidInfo = await DeviceInfoPlugin().androidInfo;

      if (androidInfo.version.sdkInt <= 32) {
        permissions.add(Permission.storage);
      } else {
        permissions.add(Permission.audio);
      }
    } else {
      permissions.add(Permission.storage);
    }

    bool isAllGranted = true;
    var msg = '';

    for (var permission in permissions) {
      final state = await permission.request();
      isAllGranted = isAllGranted && state.isGranted;
      if (!state.isGranted) {
        msg += '${permission.title}、';
      }
    }
    if (isAllGranted) {
      onGranted?.call();
    } else {
      msg = msg.substring(0, msg.length - 1);
      _showPermissionDeniedDialog(msg);
    }
  }

  static Future<Map<Permission, PermissionStatus>> request(
      List<Permission> permissions) async {
    Map<Permission, PermissionStatus> statuses = await permissions.request();
    return statuses;
  }

  static void _showPermissionDeniedDialog(String tips) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(StrRes.permissionDeniedTitle),
          content: Text(
            sprintf(StrRes.permissionDeniedHint, [tips]),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
          actions: <Widget>[
            TextButton(
              child: Text(StrRes.cancel),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text(StrRes.determine),
              onPressed: () {
                Navigator.of(context).pop();
                openAppSettings();
              },
            ),
          ],
        );
      },
    );
  }
}

extension PermissionExt on Permission {
  String get title {
    switch (this) {
      case Permission.storage:
        return StrRes.externalStorage;
      case Permission.photos:
        return StrRes.gallery;
      case Permission.camera:
        return StrRes.camera;
      case Permission.microphone:
        return StrRes.microphone;
      case Permission.notification:
        return StrRes.notification;
      default:
        return '';
    }
  }
}
