class SignalingCertificate {
  String? token;

  String? roomID;

  String? liveURL;

  List<String>? busyLineUserIDList;

  SignalingCertificate({
    this.token,
    this.roomID,
    this.liveURL,
    this.busyLineUserIDList,
  });

  SignalingCertificate.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    roomID = json['roomID'];
    liveURL = json['serverUrl'];
    busyLineUserIDList = json['busyLineUserIDList']?.cast<String>();
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['token'] = token;
    data['roomID'] = roomID;
    data['serverUrl'] = liveURL;
    data['busyLineUserIDList'] = busyLineUserIDList;
    return data;
  }
}
