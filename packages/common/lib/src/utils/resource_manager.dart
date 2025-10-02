import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:common/common.dart';

class ResourceManager {
  ResourceManager._();
  // 资源加载状态缓存
  static final Map<String, bool> _resourceStatusCache = <String, bool>{};
  // 资源重试次数缓存
  static final Map<String, int> _retryCountCache = <String, int>{};
  // 最大重试次数
  static const int _maxRetries = 3;
  // 资源加载超时时间
  static const Duration _timeout = Duration(seconds: 5);

  /// 预加载资源并检查可用性
  static Future<void> preloadResources(List<String> urls) async {
    for (final url in urls) {
      await _checkResourceAvailability(url);
    }
  }

  /// 检查资源可用性
  static Future<bool> _checkResourceAvailability(String url) async {
    if (_resourceStatusCache.containsKey(url)) {
      return _resourceStatusCache[url]!;
    }

    try {
      final dio = Dio();
      final response = await dio.head(
        url,
        options: Options(
          sendTimeout: _timeout,
          receiveTimeout: _timeout,
        ),
      );

      final isAvailable = response.statusCode == 200;
      _resourceStatusCache[url] = isAvailable;

      Logger.print('资源可用性检查: ${isAvailable ? "可用" : "不可用"}');
      return isAvailable;
    } catch (e) {
      _resourceStatusCache[url] = false;
      Logger.print('资源检查失败');
      return false;
    }
  }

  /// 获取可用的资源URL
  static Future<String> getAvailableResourceUrl(String originalUrl) async {
    // 首先检查原始URL是否可用
    final isOriginalAvailable = await _checkResourceAvailability(originalUrl);
    if (isOriginalAvailable) {
      return originalUrl;
    }

    // 原始URL不可用，尝试查找替代URL
    final alternativeUrl = await _findAlternativeResourceUrl(originalUrl);
    if (alternativeUrl != null) {
      Logger.print('使用替代资源URL');
      return alternativeUrl;
    }

    // 没有找到替代URL，返回原始URL
    Logger.print('未找到可用的替代资源URL');
    return originalUrl;
  }

  /// 查找替代资源URL
  static Future<String?> _findAlternativeResourceUrl(String originalUrl) async {
    try {
      final currentOptimalNode = NodeManager.instance.getCurrentOptimalNode();

      // 解析原始URL
      final originalUri = Uri.parse(originalUrl);
      final originalHost = originalUri.host;

      // 如果原始URL的主域名就是当前最优节点，则无需查找替代URL
      if (originalHost == currentOptimalNode ||
          originalHost ==
              currentOptimalNode
                  .replaceAll('https://', '')
                  .replaceAll('http://', '')) {
        Logger.print('原始URL已使用当前最优节点，无需查找替代');
        return originalHost;
      }

      // 构建替代URL：替换主域名为当前最优节点
      final alternativeUrl =
          originalUrl.replaceFirst(originalHost, currentOptimalNode);

      // 检查替代URL是否可用
      final isAvailable = await _checkResourceAvailability(alternativeUrl);

      if (isAvailable) {
        Logger.print('找到可用的替代资源URL: $alternativeUrl');
        return alternativeUrl;
      }

      return null;
    } catch (e) {
      Logger.print('查找替代资源URL失败: $e');
      return null;
    }
  }

  /// 批量获取可用资源URL
  static Future<List<String>> getAvailableResourceUrls(
      List<String> urls) async {
    final results = <String>[];
    for (final url in urls) {
      results.add(await getAvailableResourceUrl(url));
    }
    return results;
  }

  /// 清理资源缓存
  static void clearCache() {
    _resourceStatusCache.clear();
    _retryCountCache.clear();
    Logger.print('资源缓存已清理');
  }

  /// 清理特定资源的缓存
  static void clearResourceCache(String url) {
    _resourceStatusCache.remove(url);
    _retryCountCache.remove(url);
    Logger.print('资源缓存已清理');
  }

  /// 获取资源统计信息
  static Map<String, dynamic> getResourceStats() {
    final totalResources = _resourceStatusCache.length;
    final availableResources =
        _resourceStatusCache.values.where((available) => available).length;
    final failedResources = totalResources - availableResources;

    return {
      'total': totalResources,
      'available': availableResources,
      'failed': failedResources,
      'successRate': totalResources > 0
          ? (availableResources / totalResources * 100).toStringAsFixed(2)
          : '0.00',
    };
  }

  /// 监控资源可用性
  static Future<void> monitorResourceAvailability(List<String> urls) async {
    Logger.print('开始监控资源可用性...');

    for (final url in urls) {
      final isAvailable = await _checkResourceAvailability(url);
      if (!isAvailable) {
        Logger.print('警告: 资源不可用');
        // 这里可以添加通知逻辑
      }
    }

    Logger.print('资源可用性监控完成');
  }

  /// 重试加载资源
  static Future<String?> retryLoadResource(String url) async {
    final retryCount = _retryCountCache[url] ?? 0;

    if (retryCount >= _maxRetries) {
      Logger.print('资源重试次数已达上限');
      return null;
    }

    _retryCountCache[url] = retryCount + 1;
    Logger.print('重试加载资源 (${retryCount + 1}/$_maxRetries)');

    // 等待一段时间后重试
    await Future.delayed(Duration(seconds: retryCount + 1));

    return await getAvailableResourceUrl(url);
  }

  /// 批量重试加载资源
  static Future<List<String>> retryLoadResources(List<String> urls) async {
    final results = <String>[];
    for (final url in urls) {
      final retryResult = await retryLoadResource(url);
      results.add(retryResult ?? url);
    }
    return results;
  }
}
