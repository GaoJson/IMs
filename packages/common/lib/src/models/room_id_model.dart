class RoomIdModel {
  final List<int> roomIds;
  RoomIdModel({required this.roomIds});

  factory RoomIdModel.fromJson(Map json) {
    final list = json['roomIds'];
    if (list case List list) {
      return RoomIdModel(roomIds: list.map((e) => e as int).toList());
    }
    return RoomIdModel(roomIds: const []);
  }

  Map<String, dynamic> toJson() {
    return {
      'roomIds': roomIds,
    };
  }
}
