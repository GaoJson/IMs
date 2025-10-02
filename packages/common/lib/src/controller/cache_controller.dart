import 'dart:convert';

import 'package:common/common.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

/// flutter packages pub run build_runner build
/// flutter packages pub run build_runner build --delete-conflicting-outputs
///
class CacheController extends GetxController {
  final favoriteList = <EmojiInfo>[].obs;
  late Box favoriteBox;
  bool _isInitFavoriteList = false;

  String get userID => DataSp.getLoginCertificate()!.userID;

  void addFavoriteFromUrl(String? url, int? width, int? height) {
    var emoji = EmojiInfo(url: url, width: width, height: height);
    favoriteList.insert(0, emoji);
    favoriteBox.put(userID, favoriteList);
  }

  void addFavoriteFromPath(String path, int width, int height) async {
    // var result = await LoadingView.singleton.wrap(
    //   asyncFunction: () => OpenIM.iMManager.uploadFile(
    //     id: const Uuid().v4(),
    //     filePath: path,
    //     fileName: path,
    //   ),
    //   // asyncFunction: () => HttpUtil.uploadImageForMinio(path: path),
    // );
    var result = null;
    return;
    if (result is String) {
      final url = jsonDecode(result)['url'];
      Logger.print('url:$url');
      var emoji = EmojiInfo(url: url, width: width, height: height);
      Logger.print('addFavoriteFromPath :$url');
      favoriteList.insert(0, emoji);
      favoriteBox.put(userID, favoriteList);
    }
  }

  void delFavorite(String url) {
    favoriteList.removeWhere((element) => element.url == url);
    favoriteBox.put(userID, favoriteList);
  }

  void delFavoriteList(List<String> urlList) {
    for (final url in urlList) {
      favoriteList.removeWhere((element) => element.url == url);
    }
    favoriteBox.put(userID, favoriteList);
  }

  initFavoriteEmoji() async {
    if (!_isInitFavoriteList) {
      _isInitFavoriteList = true;
      await _initFuture;
      var list = favoriteBox.get(userID, defaultValue: <EmojiInfo>[]);
      favoriteList.assignAll((list as List).cast());
    }
  }

  List<String> get urlList => favoriteList.map((e) => e.url!).toList();

  @override
  void onClose() {
    Hive.close();
    super.onClose();
  }

  Future? _initFuture;
  @override
  void onInit() async {
    // Register Adapter
    Hive.registerAdapter(EmojiInfoAdapter());
    // open
    favoriteBox = await (_initFuture = Hive.openBox<List>('favoriteEmoji')
      ..whenComplete(() => _initFuture = null));
    super.onInit();
  }
}
