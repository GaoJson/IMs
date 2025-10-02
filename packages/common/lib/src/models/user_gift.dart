import 'dart:ffi';

class userGiftResult {
  bool? isSuccess;
  String? message;
  user_gift? gift_info;

  userGiftResult({
    this.isSuccess,
    this.message,
    this.gift_info,
  });

  userGiftResult.fromJson(Map<String, dynamic> json) {
    isSuccess = json['isSuccess'] == null ? false : json['isSuccess'];
    message = json['message'];
    gift_info = json["gift_info"] == null
        ? null
        : user_gift.fromJson(json["gift_info"]);
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['message'] = this.message;
    data['isSuccess'] = this.isSuccess;
    data["gift_info"] = this.gift_info;
    return data;
  }
}

class userGiftInfoResult {
  user_gift? gift_info;
  user_gift_detail? giftDetail;
  userGiftInfoResult({
    this.gift_info,
    this.giftDetail,
  });

  userGiftInfoResult.fromJson(Map<String, dynamic> json) {
    gift_info = user_gift.fromJson(json["gift_info"]);
    if (json["gift_detail"] != null) {
      giftDetail = user_gift_detail.fromJson(json["gift_detail"]);
    }
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data["gift_info"] = this.gift_info;
    data["gift_detail"] = this.giftDetail;
    return data;
  }
}

class giftDetailResult {
  user_gift? gift_info;
  List<user_gift_detail>? gift_detail;
  giftDetailResult({
    this.gift_info,
    this.gift_detail,
  });

  giftDetailResult.fromJson(Map<String, dynamic> json) {
    gift_info = user_gift.fromJson(json["gift_info"]);
    gift_detail = json['gift_detail'] == null
        ? []
        : (json['gift_detail'] as List)
            .map((e) => user_gift_detail.fromJson(e))
            .toList();
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data["gift_info"] = this.gift_info;
    data["gift_detail"] = this.gift_detail;
    return data;
  }
}

class user_gift {
  String? gift_name;
  int? gift_type;
  int? gift_num;
  String? description;
  String? group_id;
  String? user_id;
  String? user_name;
  String? user_faceurl;
  String? sender_id;
  String? sender_name;
  String? sender_faceurl;
  num? create_time;
  num? expire_time;
  int? gift_status;
  int? user_last_num;

  user_gift({
    this.gift_name,
    this.gift_type,
    this.gift_num,
    this.description,
    this.group_id,
    this.user_id,
    this.user_name,
    this.user_faceurl,
    this.sender_id,
    this.sender_name,
    this.sender_faceurl,
    this.create_time,
    this.expire_time,
    this.gift_status,
    this.user_last_num,
  });

  user_gift.fromJson(Map<String, dynamic> json) {
    gift_name = json["gift_name"];
    gift_type = json["gift_type"];
    gift_num = json["gift_num"];
    description = json["description"];
    group_id = json["group_id"];
    user_id = json["user_id"];
    user_name = json["user_name"];
    user_faceurl = json["user_faceurl"];
    sender_id = json["sender_id"];
    sender_name = json["sender_name"];
    create_time = json["create_time"];
    expire_time = json["expire_time"];
    gift_status = json["gift_status"];
    sender_faceurl = json["sender_faceurl"];
    user_last_num = json["user_last_num"];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data["gift_name"] = gift_name;
    data["gift_type"] = gift_type;
    data["gift_num"] = gift_num;
    data["description"] = description;
    data["group_id"] = group_id;
    data["user_id"] = user_id;
    data["user_name"] = user_name;
    data["sender_name"] = sender_name;
    data["user_faceurl"] = user_faceurl;
    data["sender_faceurl"] = sender_faceurl;
    data["sender_id"] = sender_id;
    data["user_last_num"] = user_last_num;
    return data;
  }
}

class user_gift_detail {
  String? gift_name;
  String? sender_id;
  String? sender_name;
  String? group_id;
  String? user_id;
  String? user_name;
  String? user_faceurl;
  int? gift_fund_type;
  String? gift_fund;
  int? detail_time;

  user_gift_detail({
    this.gift_name,
    this.group_id,
    this.user_id,
    this.user_name,
    this.sender_id,
    this.sender_name,
    this.user_faceurl,
    this.gift_fund_type,
    this.gift_fund,
    this.detail_time,
  });

  user_gift_detail.fromJson(Map<String, dynamic> json) {
    gift_name = json["gift_name"];
    group_id = json["group_id"];
    user_id = json["user_id"];
    user_name = json["user_name"];
    sender_id = json["sender_id"];
    sender_name = json["sender_name"];
    user_faceurl = json["user_faceurl"];
    gift_fund = json["gift_fund"];
    gift_fund_type = json["gift_fund_type"];
    detail_time = json["detail_time"];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data["gift_name"] = gift_name;
    data["group_id"] = group_id;
    data["user_id"] = user_id;
    data["user_name"] = user_name;
    data["sender_id"] = sender_id;
    data["sender_name"] = sender_name;
    data["user_faceurl"] = user_faceurl;
    data["gift_fund"] = gift_fund;
    data["gift_fund_type"] = gift_fund_type;
    data["detail_time"] = detail_time;
    return data;
  }
}
