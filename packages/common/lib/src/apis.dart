import 'package:collection/collection.dart';
import 'package:common/common.dart';
import 'package:dio/dio.dart';

class Apis {
  static Options get imTokenOptions =>
      Options(headers: {'token': DataSp.imToken});

  static Options get chatTokenOptions =>
      Options(headers: {'token': DataSp.chatToken});

  // static String get operationID =>
  //     DateTime.now().millisecondsSinceEpoch.toString();

  /// login
  static Future<LoginCertificate> login({
    String? areaCode,
    String? phoneNumber,
    String? email,
    String? password,
    String? verificationCode,
    required String account,
  }) async {
    try {
      var data = await HttpUtil.post(Urls.login, data: {
        "areaCode": areaCode,
        'phoneNumber': phoneNumber,
        'email': email,
        'password': null != password ? Utils.generateMD5(password) : null,
        'account': account,
        'platform': Utils.getPlatform(),
        'verifyCode': verificationCode,
        // 'operationID': operationID,
      });
      return LoginCertificate.fromJson(data!);
    } catch (e, s) {
      Logger.print('e:$e s:$s');
      return Future.error(e);
    }
  }

  /// 检查地址是否存在
  static Future<Map<String, dynamic>> checkAddressExist({
    required String address,
  }) async {
    try {
      var data = await HttpUtil.post(Urls.checkAddressExist, data: {
        "address": address,
      });
      return data ?? {};
    } catch (e, s) {
      Logger.print('checkAddressExist e:$e s:$s');
      return Future.error(e);
    }
  }

  /// 助记词登录
  static Future<LoginCertificate> loginWithAddress({
    required String address,
    required String password,
  }) async {
    try {
      var data = await HttpUtil.post(Urls.login, data: {
        "address": address,
        "password": Utils.generateMD5(password),
        "platform": Utils.getPlatform(),
      });
      return LoginCertificate.fromJson(data!);
    } catch (e, s) {
      Logger.print('loginWithAddress e:$e s:$s');
      return Future.error(e);
    }
  }

  /// register
  static Future<LoginCertificate> register({
    required String nickname,
    required String password,
    String? faceURL,
    String? areaCode,
    String? phoneNumber,
    String? email,
    int birth = 0,
    int gender = 1,
    required String verificationCode,
    String? invitationCode,
  }) async {
    try {
      var data = await HttpUtil.post(Urls.register, data: {
        'deviceID': DataSp.getDeviceID(),
        'verifyCode': verificationCode,
        'platform': Utils.getPlatform(),
        // 'operationID': operationID,
        'invitationCode': invitationCode,
        'autoLogin': true,
        'user': {
          "nickname": nickname,
          "faceURL": faceURL,
          'birth': birth,
          'gender': gender,
          'email': email,
          "areaCode": areaCode,
          'phoneNumber': phoneNumber,
          'password': Utils.generateMD5(password),
        },
      });
      return LoginCertificate.fromJson(data!);
    } catch (e, s) {
      Logger.print('e:$e s:$s');
      return Future.error(e);
    }
  }

  /// reset password
  static Future<dynamic> resetPassword({
    String? areaCode,
    String? phoneNumber,
    String? email,
    required String password,
    required String verificationCode,
  }) async {
    return HttpUtil.post(
      Urls.resetPwd,
      data: {
        "areaCode": areaCode,
        'phoneNumber': phoneNumber,
        'email': email,
        'password': Utils.generateMD5(password),
        'verifyCode': verificationCode,
        'platform': Utils.getPlatform(),
        // 'operationID': operationID,
      },
      options: chatTokenOptions,
    );
  }

  /// change password
  static Future<bool> changePassword({
    required String userID,
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      await HttpUtil.post(
        Urls.changePwd,
        data: {
          "userID": userID,
          'currentPassword': Utils.generateMD5(currentPassword),
          'newPassword': Utils.generateMD5(newPassword),
          'platform': Utils.getPlatform(),
          // 'operationID': operationID,
        },
        options: chatTokenOptions,
      );
      return true;
    } catch (e, s) {
      Logger.print('e:$e s:$s');
      return false;
    }
  }

  /// update user info
  static Future<dynamic> updateUserInfo({
    required String userID,
    String? account,
    String? phoneNumber,
    String? areaCode,
    String? email,
    String? nickname,
    String? faceURL,
    int? gender,
    int? birth,
    int? level,
    int? allowAddFriend,
    int? allowBeep,
    int? allowVibration,
    int? allowDirectToChat,
  }) async {
    Map<String, dynamic> param = {'userID': userID};
    void put(String key, dynamic value) {
      if (null != value) {
        param[key] = value;
      }
    }

    put('account', account);
    put('phoneNumber', phoneNumber);
    put('areaCode', areaCode);
    put('email', email);
    put('nickname', nickname);
    put('faceURL', faceURL);
    put('gender', gender);
    put('gender', gender);
    put('level', level);
    put('birth', birth);
    put('allowAddFriend', allowAddFriend);
    put('allowBeep', allowBeep);
    put('allowVibration', allowVibration);
    put('allowDirectToChat', allowDirectToChat);

    return HttpUtil.post(
      Urls.updateUserInfo,
      data: {
        ...param,
        'platform': Utils.getPlatform(),
        // 'operationID': operationID,
      },
      options: chatTokenOptions,
    );
  }

  static Future<List<UserFullInfo>?> getUserFullInfo({
    int pageNumber = 0,
    int showNumber = 10,
    required List<String> userIDList,
  }) async {
    final data = await HttpUtil.post(
      Urls.getUsersFullInfo,
      data: {
        'pagination': {'pageNumber': pageNumber, 'showNumber': showNumber},
        'userIDs': userIDList,
        'platform': Utils.getPlatform(),
        // 'operationID': operationID,
      },
      options: chatTokenOptions,
    );
    if (data['users'] is List) {
      return (data['users'] as List)
          .map((e) => UserFullInfo.fromJson(e))
          .toList();
    }
    return null;
  }

  static Future<List<UserFullInfo>?> searchUserFullInfo({
    required String content,
    int pageNumber = 0,
    int showNumber = 10,
  }) async {
    final data = await HttpUtil.post(
      Urls.searchUserFullInfo,
      data: {
        'pagination': {'pageNumber': pageNumber, 'showNumber': showNumber},
        'keyword': content,
        // 'operationID': operationID,
      },
      options: chatTokenOptions,
    );
    if (data['users'] is List) {
      return (data['users'] as List)
          .map((e) => UserFullInfo.fromJson(e))
          .toList();
    }
    return null;
  }

  static Future<UserFullInfo?> queryMyFullInfo() async {
    final list = await Apis.getUserFullInfo(
      userIDList: [DataSp.userID!],
    );
    return list?.firstOrNull;
  }

  static Future<UserFullInfo> getUserInfoOfB({
    required String userID,
  }) async {
    final data = await HttpUtil.post(
      Urls.queryUserInfo,
      showErrorToast: false,
      data: {'userID': userID},
      options: chatTokenOptions,
    );
    return UserFullInfo.fromJson(data);
  }

  /// 获取验证码
  /// [usedFor] 1：注册，2：重置密码 3：登录
  static Future<bool> requestVerificationCode({
    String? areaCode,
    String? phoneNumber,
    String? email,
    required int usedFor,
    String? invitationCode,
  }) async {
    return HttpUtil.post(
      Urls.getVerificationCode,
      data: {
        "areaCode": areaCode,
        "phoneNumber": phoneNumber,
        "email": email,
        // 'operationID': operationID,
        'usedFor': usedFor,
        'invitationCode': invitationCode
      },
    ).then((value) {
      toast(StrRes.sentSuccessfully);
      return true;
    }).catchError((e, s) {
      Logger.print('e:$e s:$s');
      return false;
    });
  }

  /// 校验验证码
  static Future<dynamic> checkVerificationCode({
    String? areaCode,
    String? phoneNumber,
    String? email,
    required String verificationCode,
    required int usedFor,
    String? invitationCode,
  }) {
    return HttpUtil.post(
      Urls.checkVerificationCode,
      data: {
        "phoneNumber": phoneNumber,
        "areaCode": areaCode,
        "email": email,
        "verifyCode": verificationCode,
        "usedFor": usedFor,
        // 'operationID': operationID,
        'invitationCode': invitationCode
      },
    );
  }

  static Future<SignalingCertificate> getTokenForRTC(
      String roomID, String userID) async {
    return HttpUtil.post(
      Urls.getTokenForRTC,
      data: {
        "room": roomID,
        "identity": userID,
      },
      options: chatTokenOptions,
    ).then((value) {
      final signaling = SignalingCertificate.fromJson(value)..roomID = roomID;
      return signaling;
    }).catchError((e, s) {
      Logger.print('e:$e s:$s');
    });
  }

  ///更新检测
  static Future<UpgradeInfo> checkUpgradeV2() async {
    var result = await HttpUtil.post(
      Urls.upgrade,
      data: {
        'platform': Utils.getPlatform().toString(),
      },
      showErrorToast: false,
    );

    // 处理version为null的情况
    if (result["version"] == null) {
      throw Exception('No update version information available');
    }

    return UpgradeInfo.fromJson(result["version"]);
  }

  static Future<dynamic> uploadLogs({
    String? filename,
    String? url,
    String? version,
  }) {
    return HttpUtil.post(
      Urls.uploadLogsUrl,
      data: {
        'platform': Utils.getPlatform(),
        'fileURLs': [
          {
            "filename": filename,
            "URL": url,
          }
        ],
        'systemType': 'flutter',
        'version': version,
        'ex': '',
      },
      options: imTokenOptions,
    );
  }

  static void queryUserOnlineStatus({
    required List<String> uidList,
    Function(Map<String, String>)? onlineStatusDescCallback,
    Function(Map<String, bool>)? onlineStatusCallback,
  }) async {
    var resp = await dio.post<Map<String, dynamic>>(
      Urls.userOnlineStatus,
      data: {
        // 'operationID': operationID,
        "userIDList": uidList,
      },
      options: imTokenOptions,
    );
    Map<String, dynamic> map = resp.data!;
    if (map['errCode'] == 0 && map['data'] is List) {
      _handleStatus(
        (map['data'] as List).map((e) => OnlineStatus.fromJson(e)).toList(),
        onlineStatusCallback: onlineStatusCallback,
        onlineStatusDescCallback: onlineStatusDescCallback,
      );
    }
  }

  static Future subscribeUsersStatus(List<String> userIDs) async {
    return HttpUtil.post(
      '${Config.imApiUrl}/user/subscribe_users_status',
      data: {
        'userID': DataSp.userID,
        'userIDs': userIDs,
        'genre': 1,
      },
      options: imTokenOptions,
    );
  }

  /// discoverPageURL
  /// ordinaryUserAddFriend,
  /// bossUserID,
  /// adminURL ,
  /// allowSendMsgNotFriend
  /// needInvitationCodeRegister
  /// robots
  static Future<Map<String, dynamic>> getClientConfig() async {
    var result = await HttpUtil.post(
      Urls.getClientConfig,
      data: {
        // 'operationID': operationID,
      },
      options: chatTokenOptions,
      showErrorToast: false,
    );
    return result['config'] ?? {};
  }

  static _handleStatus(
    List<OnlineStatus> list, {
    Function(Map<String, String>)? onlineStatusDescCallback,
    Function(Map<String, bool>)? onlineStatusCallback,
  }) {
    final statusDesc = <String, String>{};
    final status = <String, bool>{};
    for (var e in list) {
      if (e.status == 'online') {
        // IOSPlatformStr     = "IOS"
        // AndroidPlatformStr = "Android"
        // WindowsPlatformStr = "Windows"
        // OSXPlatformStr     = "OSX"
        // WebPlatformStr     = "Web"
        // MiniWebPlatformStr = "MiniWeb"
        // LinuxPlatformStr   = "Linux"
        final pList = <String>[];
        for (var platform in e.detailPlatformStatus!) {
          if (platform.platform == "Android" || platform.platform == "IOS") {
            pList.add(StrRes.phoneOnline);
          } else if (platform.platform == "Windows") {
            pList.add(StrRes.pcOnline);
          } else if (platform.platform == "Web") {
            pList.add(StrRes.webOnline);
          } else if (platform.platform == "MiniWeb") {
            pList.add(StrRes.webMiniOnline);
          } else {
            statusDesc[e.userID!] = StrRes.online;
          }
        }
        statusDesc[e.userID!] = '${pList.join('/')}${StrRes.online}';
        status[e.userID!] = true;
      } else {
        statusDesc[e.userID!] = StrRes.offline;
        status[e.userID!] = false;
      }
    }
    onlineStatusDescCallback?.call(statusDesc);
    onlineStatusCallback?.call(status);
  }

  static Future<List<UniMPInfo>> queryUniMPList() async {
    var result = await HttpUtil.post(
      Urls.uniMPUrl,
      data: {
        // 'operationID': operationID,
      },
      options: chatTokenOptions,
      showErrorToast: false,
    );
    return (result['applets'] as List)
        .map((e) => UniMPInfo.fromJson(e))
        .toList();
  }

  static Future<userFund> queryMyFund() async {
    var result = await HttpUtil.post(
      Urls.myFund,
      data: {},
      options: chatTokenOptions,
      showErrorToast: false,
    );
    return userFund.fromJson(result);
  }

  static Future<bool> fundPasswordSet({
    required String userID,
    required String password,
  }) async {
    try {
      await HttpUtil.post(
        Urls.fundPasswordset,
        data: {
          'userID': userID,
          'password': Utils.generateMD5(password),
        },
        options: chatTokenOptions,
      );
      return true;
    } catch (e, s) {
      Logger.print('e:$e s:$s');
      return false;
    }
  }

  static Future<dynamic> fundPasswordUpdate({
    required String userID,
    required String currentPassword,
    required String newPassword,
  }) async {
    return await HttpUtil.post(
      Urls.fundPasswordUpdate,
      data: {
        'userID': userID,
        'currentPassword': Utils.generateMD5(currentPassword),
        'newPassword': Utils.generateMD5(newPassword),
      },
      options: chatTokenOptions,
    );
  }

  static Future<dynamic> fundPasswordCheck(
      {required String userID, required String password}) async {
    return await HttpUtil.post(
      Urls.fundPasswordCheck,
      data: {
        'userID': userID,
        'password': Utils.generateMD5(password),
      },
      options: chatTokenOptions,
    );
  }

  /**
   * 创建红包接口
   */
  static Future<userGiftResult> giftCreate({
    required int giftType,
    required int giftNum,
    required double totalPrice,
    required String description,
    required String groupId,
    required String userId,
    required String password,
  }) async {
    var result = await HttpUtil.post(
      Urls.giftCreate,
      data: {
        'gift_type': giftType,
        'gift_num': giftNum,
        'total_price': totalPrice,
        'description': description,
        'group_id': groupId,
        'user_id': userId,
        'password': Utils.generateMD5(password),
      },
      options: chatTokenOptions,
      showErrorToast: false,
    );
    return userGiftResult.fromJson(result);
  }

  /**
   * 开红包
   */
  static Future<dynamic> GiftAccept({
    required String giftName,
    required String groupId,
    required String userId,
  }) async {
    return await HttpUtil.post(
      Urls.giftAccept,
      data: {
        'gift_name': giftName,
        'group_id': groupId,
        'user_id': userId,
      },
      options: chatTokenOptions,
      showErrorToast: false,
    );
  }

  /**
   * 查看自己跟红包之间的领取情况
   */
  static Future<userGiftInfoResult> giftInfo({
    required String giftName,
    required String groupId,
    required String userId,
  }) async {
    final result = await HttpUtil.post(
      Urls.giftInfo,
      data: {
        'gift_name': giftName,
        'group_id': groupId,
        'user_id': userId,
      },
      options: chatTokenOptions,
      showErrorToast: false,
    );
    return userGiftInfoResult.fromJson(result);
  }

  static Future<giftDetailResult> giftDetail({
    required String giftName,
  }) async {
    final result = await HttpUtil.post(
      Urls.giftDetail,
      data: {
        'gift_name': giftName,
      },
      options: chatTokenOptions,
      showErrorToast: false,
    );
    return giftDetailResult.fromJson(result);
  }

  static Future<LoginCertificate> googleLogin({
    String? displayName,
    String? email,
    String? id,
    String? photoURL,
    String? accessToken,
  }) async {
    try {
      var data = await HttpUtil.post(Urls.googleLogin, data: {
        "displayName": displayName,
        'email': email,
        'id': id,
        'photoURL': photoURL,
        'accessToken': accessToken,
        'ip': "",
        "deviceID": DataSp.getDeviceID(),
        'platform': Utils.getPlatform(),
      });
      return LoginCertificate.fromJson(data!);
    } catch (e, s) {
      Logger.print('e:$e s:$s');
      return Future.error(e);
    }
  }

  static Future<LoginCertificate> appleLogin({
    String? authorizationCode,
    String? email,
  }) async {
    try {
      var data = await HttpUtil.post(Urls.appleLogin, data: {
        'authorizationCode': authorizationCode,
        'email': email,
        'ip': "",
        "deviceID": DataSp.getDeviceID(),
        'platform': Utils.getPlatform(),
      });
      return LoginCertificate.fromJson(data!);
    } catch (e, s) {
      Logger.print('e:$e s:$s');
      return Future.error(e);
    }
  }

  static accountCancel({
    required String userID,
  }) async {
    try {
      await HttpUtil.post(
        Urls.accountCancel,
        data: {
          "userId": userID,
        },
        options: chatTokenOptions,
        showErrorToast: false,
      );
    } catch (e, s) {
      Logger.print('e:$e s:$s');
      return Future.error(e);
    }
  }

  static revokeMessage({
    required String conversationID,
    required int seq,
  }) async {
    try {
      await HttpUtil.post(
        Urls.revokeMessage,
        data: {
          "conversationID": conversationID,
          "seq": seq,
        },
        options: chatTokenOptions,
        showErrorToast: false,
      );
    } catch (e, s) {
      Logger.print('e:$e s:$s');
      return Future.error(e);
    }
  }

  /// 获取文件传输助手id
  static Future<SysRoleModel> getSysRoleId(String role) async {
    try {
      final res = await HttpUtil.post(Urls.sysRoleId, data: {
        'role': role,
      });
      return SysRoleModel.fromJson(res);
    } catch (e, s) {
      Logger.print('$e\n$s');
      return SysRoleModel();
    }
  }

  static Future<void> updateGetuiCid(String cid) async {
    //   try {
    //     await HttpUtil.post(Urls.updateGetuiCid, data: {
    //       'cid': cid,
    //     });
    //   } catch (e, s) {
    //     Logger.print('$e\n$s');
    //   }
  }

  static Future<MessageReadModel> getMsgUserList({
    required String groupID,
    required String msgID,
    required String type,
  }) async {
    try {
      final res = await HttpUtil.post(
        Urls.getMsgReadList,
        data: {
          'groupID': groupID,
          'msgID': msgID,
          'type': type,
        },
        options: imTokenOptions,
      );
      return MessageReadModel.fromJson(res);
    } catch (e) {
      Logger.print(e);
    }
    return const MessageReadModel([]);
  }

  static Future<void> updateIosPushToken(String pushToken) async {
    try {
      await HttpUtil.post(
        Urls.iosPushToken,
        data: {
          'pushToken': pushToken,
        },
        options: chatTokenOptions,
      );
    } catch (e) {
      Logger.print(e);
    }
  }

  static Future<void> unBindIosPushToken() async {
    try {
      await HttpUtil.post(
        Urls.iosUnbindPushToken,
        options: chatTokenOptions,
      );
    } catch (e) {
      Logger.print(e);
    }
  }

  static Future<void> setFriendRemark(String userId, String remark) async {
    await HttpUtil.post(Urls.setFriendRemark, options: imTokenOptions, data: {
      'ownerUserID': DataSp.userID,
      'friendUserID': userId,
      'remark': remark,
    });
  }

  /// test
  static Future<dynamic> getFriendList(String userId) async {
    final data =
        await HttpUtil.post(Urls.getFriendList, options: imTokenOptions, data: {
      'UserID': userId,
      'pagination': {
        'pageNumber': 1,
        'showNumber': 100,
      }
    });
    return data;
  }

  /// test
  static Future<dynamic> getGroup(String userId) async {
    final data =
        await HttpUtil.post(Urls.getGroupRecv, options: imTokenOptions, data: {
      'fromUserID': userId,
      'pagination': {
        'pageNumber': 1,
        'showNumber': 100,
      }
    });
    return data;
  }

  static Future<dynamic> addFriend(String userId, String reason) async {
    final data =
        await HttpUtil.post(Urls.addFriend, options: imTokenOptions, data: {
      'fromUserID': DataSp.userID,
      'toUserID': userId,
      'reqMsg': reason,
    });
    return data;
  }

  static Future<String> getTencentUseSig() async {
    final data = await HttpUtil.post(
      Urls.refreshRTCSig,
      options: chatTokenOptions,
      data: {},
    );

    if (data case {'tencentRTCSig': String sig}) {
      return sig;
    }
    return '';
  }
}
