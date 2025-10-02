
class TencentCloudChatAppStorage {
  // 私有构造函数
  TencentCloudChatAppStorage._internal();

  // 静态实例（懒加载）
  static final TencentCloudChatAppStorage _instance = TencentCloudChatAppStorage._internal();

  // 工厂构造函数返回同一个实例
  factory TencentCloudChatAppStorage() => _instance;

  // 存储的一些信息
  String? inputLanguage;
  String? outputLanguage;


  // 清空
  void clear() {

  }
}