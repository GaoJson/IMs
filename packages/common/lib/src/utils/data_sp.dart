import 'package:common/common.dart';
import 'package:common/src/models/room_id_model.dart';
import 'package:uuid/uuid.dart';

class DataSp {
  static const _loginCertificate = 'loginCertificate';
  static const _userId = '_userId';
  static const _loginAccount = 'loginAccount';
  static const _server = "server";
  static const _ip = 'ip';
  static const _deviceID = 'deviceID';
  static const _ignoreUpdate = 'ignoreUpdate';
  static const _language = "language";
  static const _groupApplication = "%s_groupApplication";
  static const _friendApplication = "%s_friendApplication";
  static const _enabledVibration = 'enabledVibration';
  static const _enabledRing = 'enabledRing';
  static const _screenPassword = '%s_screenPassword';
  static const _enabledBiometric = '%s_enabledBiometric';
  static const _chatFontSizeFactor = '%s_chatFontSizeFactor';
  static const _chatBackground = '%s_chatBackground';
  static const _pubKey = '_pubKey';
  static const _sysRole = '_sysRole';
  static const _speakerOrEar = '_speakerOrEar';
  static const _autoStart = '_autoStart';
  static const _autoPickup = '_autoPickup';
  static const _platformId = '_platformId';
  static const _roomIds = '_roomId';
  static const _sigUpdateTime = '_sigUpdateTime';

  DataSp._();

  static init() async {
    await SpUtil().init();
  }

  static String getKey(String key) {
    return key;
  }

  static String? get imToken => getLoginCertificate()?.imToken;
  static String? get walletToken => getLoginCertificate()?.walletToken;
  static String? get secretKey => getLoginCertificate()?.secretKey;

  static String? get chatToken => getLoginCertificate()?.chatToken;

  static String? get userID => getLoginCertificate()?.userID;
  static String? get tencentRTCSig => getLoginCertificate()?.tencentRTCSig;

  static Future<bool>? putLoginCertificate(LoginCertificate lc) {
    SpUtil().preferencesAsync.setString(_userId, lc.userID);
    setSigUpdateTime(DateTime.now().millisecondsSinceEpoch);
    return SpUtil().putObject(_loginCertificate, lc);
  }

  static int? get sigUpdateTime => SpUtil().getInt(_sigUpdateTime);
  static Future<void> setSigUpdateTime(int time) async {
    await SpUtil().putInt(_sigUpdateTime, time);
  }

  /// {
  ///   "phone"    :"",
  ///   "areaCode" :"",
  ///   "email"    :"",
  /// }
  static Future<bool>? putLoginAccount(Map map) {
    return SpUtil().putObject(_loginAccount, map);
  }

  static LoginCertificate? getLoginCertificate() {
    return SpUtil()
        .getObj(_loginCertificate, (v) => LoginCertificate.fromJson(v.cast()));
  }

  static Future<bool>? removeLoginCertificate() {
    SpUtil().preferencesAsync.remove(_userId);
    return SpUtil().remove(_loginCertificate);
  }

  static Map? getLoginAccount() {
    return SpUtil().getObject(_loginAccount);
  }

  static Future<bool>? putServerConfig(Map<String, String> config) {
    return SpUtil().putObject(_server, config);
  }

  static Map? getServerConfig() {
    return SpUtil().getObject(_server);
  }

  static Future<bool>? putServerIP(String ip) {
    return SpUtil().putString(ip, ip);
  }

  static String? getServerIP() {
    return SpUtil().getString(_ip);
  }

  static String getDeviceID() {
    String id = SpUtil().getString(_deviceID) ?? '';
    if (id.isEmpty) {
      id = const Uuid().v4();
      SpUtil().putString(_deviceID, id);
    }
    return id;
  }

  static Future<bool>? putIgnoreVersion(String version) {
    return SpUtil().putString(_ignoreUpdate, version);
  }

  static String? getIgnoreVersion() {
    return SpUtil().getString(_ignoreUpdate);
  }

  static Future<bool>? putLanguage(int index) {
    return SpUtil().putInt(_language, index);
  }

  static int getLanguage() {
    return SpUtil().getInt(_language, defValue: 0)!;
  }

  static Future<bool>? putHaveReadUnHandleGroupApplication(
      List<String> idList) {
    return SpUtil().putStringList(getKey(_groupApplication), idList);
  }

  static Future<bool>? putHaveReadUnHandleFriendApplication(
      List<String> idList) {
    return SpUtil().putStringList(getKey(_friendApplication), idList);
  }

  static List<String>? getHaveReadUnHandleGroupApplication() {
    return SpUtil().getStringList(getKey(_groupApplication), defValue: []);
  }

  static List<String>? getHaveReadUnHandleFriendApplication() {
    return SpUtil().getStringList(getKey(_friendApplication), defValue: []);
  }

  static Future<bool>? putLockScreenPassword(String password) {
    return SpUtil().putString(getKey(_screenPassword), password);
  }

  static Future<bool>? clearLockScreenPassword() {
    return SpUtil().remove(getKey(_screenPassword));
  }

  static String? getLockScreenPassword() {
    return SpUtil().getString(getKey(_screenPassword), defValue: null);
  }

  static Future<bool>? openBiometric() {
    return SpUtil().putBool(getKey(_enabledBiometric), true);
  }

  static bool? isEnabledBiometric() {
    return SpUtil().getBool(getKey(_enabledBiometric), defValue: null);
  }

  static Future<bool>? closeBiometric() {
    return SpUtil().remove(getKey(_enabledBiometric));
  }

  static Future<bool>? putChatFontSizeFactor(double factor) {
    return SpUtil().putDouble(getKey(_chatFontSizeFactor), factor);
  }

  static double getChatFontSizeFactor() {
    return SpUtil().getDouble(
      getKey(_chatFontSizeFactor),
      defValue: Config.textScaleFactor,
    )!;
  }

  static Future<bool>? putChatBackground(String path) {
    return SpUtil().putString(getKey(_chatBackground), path);
  }

  static String? getChatBackground() {
    return SpUtil().getString(getKey(_chatBackground));
  }

  static Future<bool>? clearChatBackground() {
    return SpUtil().remove(getKey(_chatBackground));
  }

  static SysRoleModel getSysRole() {
    final data = SpUtil().getObj(_sysRole, (json) {
      return SysRoleModel.fromJson(json.cast());
    });

    return data ?? SysRoleModel();
  }

  static bool get isSpeaker {
    final data = SpUtil().getBool(_speakerOrEar, defValue: true);
    return data ?? true;
  }

  static void setSpeaker(bool isSpeaker) {
    SpUtil().putBool(_speakerOrEar, isSpeaker);
  }

  static void setAutoStart(bool autoStart) {
    SpUtil().putBool(_autoStart, autoStart);
  }

  static bool getAutoStart() {
    return SpUtil().getBool(_autoStart) ?? false;
  }

  static void setAutoPickup(List<String>? key) {
    if (key == null) {
      SpUtil().preferencesAsync.remove(_autoPickup);
      return;
    }
    SpUtil().preferencesAsync.setStringList(_autoPickup, key);
  }

  static Future<List<String>?> getAutoPickup() {
    return SpUtil().preferencesAsync.getStringList(_autoPickup);
  }

  static int? getPlatformId() {
    return SpUtil().getInt(_platformId, defValue: null);
  }

  static void setPlatformId(int id) {
    SpUtil().putInt(_platformId, id);
  }

  static List<int> getRoomId() {
    final data = SpUtil().getObj(_roomIds, (data) {
      return RoomIdModel.fromJson(data).roomIds;
    });
    return data ?? [];
  }

  static void setRoomId(List<int> ids) {
    SpUtil().putObject(_roomIds, RoomIdModel(roomIds: ids));
  }
}

abstract final class WalletSp {
  static String get pubKey {
    return SpUtil().getString(DataSp._pubKey) ?? '';
  }

  static Future<bool>? setPubKey(String token) {
    return SpUtil().putString(DataSp._pubKey, token);
  }
}
