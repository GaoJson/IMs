import 'dart:convert';

/// 软件更新
class UpgradeInfo {
  String? version;
  bool? force;
  String? url;
  bool? latest;
  String? text;

  UpgradeInfo(
      {this.version,
      this.force,
      this.url,
        this.latest,
      this.text});

  UpgradeInfo.fromJson(Map<String, dynamic> json) {
    version = json['version'];
    force = json['force'];
    url = json['url'];
    text = json['text'];
    latest = json['latest'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['version'] = version;
    data['force'] = force;
    data['url'] = url;
    data['text'] = text;
    data['latest'] = latest;
    return data;
  }

  @override
  String toString() {
    return jsonEncode(this);
  }
}
