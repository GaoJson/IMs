class MessageReadModel {
  final List<MessageReadUser> users;

  const MessageReadModel(this.users);

  factory MessageReadModel.fromJson(Map json) {
    final users = json['users'];
    if (users case List users) {
      final list = users.cast<Map>().map(MessageReadUser.fromJson).toList();
      return MessageReadModel(list);
    }
    return const MessageReadModel([]);
  }
}

class MessageReadUser {
  final String? userID;
  final String? nickname;
  final String? faceURL;
  MessageReadUser({this.userID, this.nickname, this.faceURL});
  factory MessageReadUser.fromJson(Map json) {
    return MessageReadUser(
      userID: json['userID'],
      nickname: json['nickname'],
      faceURL: json['faceURL'],
    );
  }
}
