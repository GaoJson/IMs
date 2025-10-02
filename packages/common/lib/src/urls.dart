import 'config.dart';

abstract final class Urls {
  static final onlineStatus =
      "${Config.imApiUrl}/manager/get_users_online_status";
  static final userOnlineStatus =
      "${Config.imApiUrl}/user/get_users_online_status";
  static final userStatus =
      "${Config.imApiUrl}/user/get_users_status";
  static final queryAllUsers = "${Config.imApiUrl}/manager/get_all_users_uid";

  /// toc
  static final updateUserInfo = "${Config.appAuthUrl}/user/update";

  /// to B
  // static final updateUserInfo = "${Config.appAuthUrl}/user/update";

  static final getUsersFullInfo = "${Config.appAuthUrl}/user/find/full";
  static final searchUserFullInfo = "${Config.appAuthUrl}/user/search/full";

  /// to B
  static final queryUserInfo = "${Config.appAuthUrl}/user/info";

  /// 登录注册 独立于im的业务
  static final getVerificationCode = "${Config.appAuthUrl}/account/code/send";
  static final checkVerificationCode =
      "${Config.appAuthUrl}/account/code/verify";
  static final register = "${Config.appAuthUrl}/account/register";

  /// to B
  // static final resetPwd = "${Config.appAuthUrl}/user/reset_password";

  /// toc
  static final resetPwd = "${Config.appAuthUrl}/account/password/reset";

  static final changePwd = "${Config.appAuthUrl}/account/password/change";

  /// toc
  static final login = "${Config.appAuthUrl}/account/login";
  static final checkAddressExist = "${Config.appAuthUrl}/account/check_address_exist";

  /// to B
  // static final login = "${Config.appAuthUrl}/user/login";

  static final upgrade = "${Config.appAuthUrl}/application/latest_version";
  static final getTokenForRTC = "${Config.appAuthUrl}/user/rtc/get_token";
  /// 全局配置
  static final getClientConfig = '${Config.appAuthUrl}/client_config/get';

  /// 小程序
  static final uniMPUrl = '${Config.appAuthUrl}/applet/find';
  /// 上传日志
  static final uploadLogsUrl = '${Config.imApiUrl}/third/logs/upload';

  /// 个人账户查询
  static final myFund = '${Config.appAuthUrl}/fund/info';

  static final fundPasswordset = '${Config.appAuthUrl}/fund/password/set';

  static final fundPasswordUpdate = '${Config.appAuthUrl}/fund/password/update';

  static final fundPasswordCheck = '${Config.appAuthUrl}/fund/password/check';

  static final giftCreate = '${Config.appAuthUrl}/gift/create';

  static final giftAccept = '${Config.appAuthUrl}/gift/accept';

  static final giftInfo = '${Config.appAuthUrl}/gift/info';

  static final giftDetail = '${Config.appAuthUrl}/gift/detail';

  static final googleLogin = '${Config.appAuthUrl}/account/google/login';

  static final appleLogin = '${Config.appAuthUrl}/account/apple/login';

  static final accountCancel = '${Config.appAuthUrl}/account/cancel';

  static final revokeMessage = '${Config.appAuthUrl}/msg/revoke';

  static final sysRoleId = '${Config.appAuthUrl}/sys_role/search_id';

  static final addFavorite = '${Config.appAuthUrl}/favorites/create';
  static final removeFavorite = '${Config.appAuthUrl}/favorites/del';
  static final getFavorites = '${Config.appAuthUrl}/favorites/search';

  /// fcm token
  static final setFcmToken = '${Config.appAuthUrl}/user/fcm/set_token';
  static final removeFcmToken = '${Config.appAuthUrl}/user/fcm/remove_token';
  static final updateGetuiCid = '${Config.appAuthUrl}/user/gt/bind_cid';

  static final getMsgReadList = '${Config.imApiUrl}/group/get_group_msg_read_state';
  static final iosPushToken = '${Config.appAuthUrl}/user/ios/bindPushToken';
  static final iosUnbindPushToken = '${Config.appAuthUrl}/user/ios/unBindPushToken';
  static final setFriendRemark = '${Config.imApiUrl}/friend/set_friend_remark';
  static final getFriendList = '${Config.imApiUrl}/friend/get_friend_list';
  static final getGroupRecv = '${Config.imApiUrl}/group/get_recv_group_applicationList';
  static final addFriend = '${Config.imApiUrl}/friend/add_friend';

  static final refreshRTCSig = '${Config.appAuthUrl}/account/tencent/refreshRTCSig';
}
