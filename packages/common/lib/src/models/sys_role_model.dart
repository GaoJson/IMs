class SysRoleModel {
  SysRoleModel({this.isSuccess, this.userID});
  final bool? isSuccess;
  final String? userID;

  factory SysRoleModel.fromJson(Map<String, dynamic> json) {
    return SysRoleModel(isSuccess: json['isSuccess'], userID: json['userID']);
  }

  Map<String, dynamic> toJson() {
    return {
      'isSuccess': isSuccess,
      'userID': userID,
    };
  }
}
