import 'dart:convert';

class LoginCertificate {
  String userID;
  String imToken; // im的
  String chatToken; // 业务服务器的
  String walletToken;
  String secretKey;
  String tencentRTCSig;
  LoginCertificate.fromJson(Map<String, dynamic> map)
      : userID = map["userID"] ?? '',
        imToken = map["imToken"] ?? '',
        walletToken = map['walletToken'] ?? '',
        secretKey = map['secretKey'] ?? '',
        tencentRTCSig = map['tencentRTCSig'] ?? '',
        chatToken = map['chatToken'] ?? '';

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['userID'] = userID;
    data['imToken'] = imToken;
    data['secretKey'] = secretKey;
    data['walletToken'] = walletToken;
    data['chatToken'] = chatToken;
    data['tencentRTCSig'] = tencentRTCSig;
    return data;
  }

  @override
  String toString() {
    return jsonEncode(this);
  }
}
