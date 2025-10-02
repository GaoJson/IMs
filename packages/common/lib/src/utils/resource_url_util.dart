import 'package:dio/dio.dart';
import 'package:common/common.dart';

class ResourceUrlUtil {
  ResourceUrlUtil._();
  // 缓存失效的URL，避免重复尝试
  static final Map<String, String> _failedUrlCache = <String, String>{};
  // 支持的资源类型
  static const List<String> _supportedExtensions = [
    // 图片
    '.jpg', '.jpeg', '.png', '.gif', '.bmp', '.webp', '.svg',
    // 视频
    '.mp4', '.avi', '.mov', '.wmv', '.flv', '.webm', '.mkv',
    // 音频
    '.mp3', '.wav', '.aac', '.flac', '.ogg', '.m4a',
    // 文档
    '.pdf', '.doc', '.docx', '.xls', '.xlsx', '.ppt', '.pptx', '.txt',
    // 压缩文件
    '.zip', '.rar', '.7z', '.tar', '.gz',
    // 其他
    '.apk', '.ipa', '.exe', '.dmg'
  ];

  /// 处理资源URL，支持失效链接自动切换
  static Future<String> processUrl(String? url) async {
    if (url == null || url.isEmpty) {
      return '';
    }

    // 如果已经是完整的URL（http或https开头），检查是否需要切换服务器
    if (url.startsWith('http://') || url.startsWith('https://')) {
      return await _processFullUrl(url);
    }

    // 如果是以/开头的相对路径，添加当前最优节点域名
    if (url.startsWith('/')) {
      final currentOptimalNode = NodeManager.instance
          .getCurrentOptimalNode()
          .replaceAll('https://', '')
          .replaceAll('http://', '');
      return 'https://$currentOptimalNode$url';
    }

    // 如果是其他格式，可能是相对路径，添加当前最优节点域名
    final currentOptimalNode = NodeManager.instance
        .getCurrentOptimalNode()
        .replaceAll('https://', '')
        .replaceAll('http://', '');
    return 'https://$currentOptimalNode/$url';
  }

  /// 处理完整URL，支持失效链接自动切换
  static Future<String> _processFullUrl(String url) async {
    // 检查是否在失效缓存中
    if (_failedUrlCache.containsKey(url)) {
      final alternativeUrl = _failedUrlCache[url]!;
      Logger.print('使用缓存的替代URL');
      return alternativeUrl;
    }

    // 检查URL是否可访问
    final isAccessible = await _checkUrlAccessibility(url);
    if (isAccessible) {
      return url;
    }

    // URL不可访问，尝试切换到其他服务器
    final alternativeUrl = await _findAlternativeUrl(url);
    if (alternativeUrl != null) {
      _failedUrlCache[url] = alternativeUrl;
      Logger.print('URL失效，切换到替代方案');
      return alternativeUrl;
    }

    // 没有找到替代URL，返回原URL
    Logger.print('URL失效且无替代方案');
    return url;
  }

  /// 检查URL是否可访问
  static Future<bool> _checkUrlAccessibility(String url) async {
    try {
      final dio = Dio();
      final response = await dio.head(
        url,
        options: Options(
          sendTimeout: const Duration(seconds: 3),
          receiveTimeout: const Duration(seconds: 3),
        ),
      );
      return response.statusCode == 200;
    } catch (e) {
      Logger.print('URL检查失败');
      return false;
    }
  }

  /// 查找替代URL
  static Future<String?> _findAlternativeUrl(String originalUrl) async {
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
      final isAvailable = await _checkUrlAccessibility(alternativeUrl);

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

  /// 批量处理资源URL列表
  static Future<List<String>> processUrls(List<String> urls) async {
    final results = <String>[];
    for (final url in urls) {
      results.add(await processUrl(url));
    }
    return results;
  }

  /// 处理头像URL
  static Future<String> processAvatarUrl(String? url) async {
    return await processUrl(url);
  }

  /// 处理图片URL
  static Future<String> processImageUrl(String? url) async {
    return await processUrl(url);
  }

  /// 处理文件URL
  static Future<String> processFileUrl(String? url) async {
    return await processUrl(url);
  }

  /// 处理视频URL
  static Future<String> processVideoUrl(String? url) async {
    return await processUrl(url);
  }

  /// 处理音频URL
  static Future<String> processAudioUrl(String? url) async {
    return await processUrl(url);
  }

  /// 处理文档URL
  static Future<String> processDocumentUrl(String? url) async {
    return await processUrl(url);
  }

  /// 同步版本的方法（向后兼容）
  static String processUrlSync(String? url) {
    if (url == null || url.isEmpty) {
      return '';
    }

    // 如果已经是完整的URL（http或https开头），直接返回
    if (url.startsWith('http://') || url.startsWith('https://')) {
      return url;
    }

    // 如果是以/开头的相对路径，添加当前最优节点域名
    if (url.startsWith('/')) {
      final currentOptimalNode = NodeManager.instance
          .getCurrentOptimalNode()
          .replaceAll('https://', '')
          .replaceAll('http://', '');
      return 'https://$currentOptimalNode$url';
    }

    // 如果是其他格式，可能是相对路径，添加当前最优节点域名
    final currentOptimalNode = NodeManager.instance
        .getCurrentOptimalNode()
        .replaceAll('https://', '')
        .replaceAll('http://', '');
    return 'https://$currentOptimalNode/$url';
  }

  /// 检查URL是否需要处理
  static bool needsProcessing(String? url) {
    if (url == null || url.isEmpty) {
      return false;
    }

    // 如果已经是完整的URL，不需要处理
    if (url.startsWith('http://') || url.startsWith('https://')) {
      return false;
    }

    return true;
  }

  /// 检查是否为支持的资源类型
  static bool isSupportedResource(String? url) {
    if (url == null || url.isEmpty) {
      return false;
    }

    final lowerUrl = url.toLowerCase();
    return _supportedExtensions.any((ext) => lowerUrl.endsWith(ext));
  }

  /// 获取资源类型
  static String getResourceType(String? url) {
    if (url == null || url.isEmpty) {
      return 'unknown';
    }

    final lowerUrl = url.toLowerCase();

    // 图片
    if (lowerUrl.endsWith('.jpg') ||
        lowerUrl.endsWith('.jpeg') ||
        lowerUrl.endsWith('.png') ||
        lowerUrl.endsWith('.gif') ||
        lowerUrl.endsWith('.bmp') ||
        lowerUrl.endsWith('.webp') ||
        lowerUrl.endsWith('.svg')) {
      return 'image';
    }

    // 视频
    if (lowerUrl.endsWith('.mp4') ||
        lowerUrl.endsWith('.avi') ||
        lowerUrl.endsWith('.mov') ||
        lowerUrl.endsWith('.wmv') ||
        lowerUrl.endsWith('.flv') ||
        lowerUrl.endsWith('.webm') ||
        lowerUrl.endsWith('.mkv')) {
      return 'video';
    }

    // 音频
    if (lowerUrl.endsWith('.mp3') ||
        lowerUrl.endsWith('.wav') ||
        lowerUrl.endsWith('.aac') ||
        lowerUrl.endsWith('.flac') ||
        lowerUrl.endsWith('.ogg') ||
        lowerUrl.endsWith('.m4a')) {
      return 'audio';
    }

    // 文档
    if (lowerUrl.endsWith('.pdf') ||
        lowerUrl.endsWith('.doc') ||
        lowerUrl.endsWith('.docx') ||
        lowerUrl.endsWith('.xls') ||
        lowerUrl.endsWith('.xlsx') ||
        lowerUrl.endsWith('.ppt') ||
        lowerUrl.endsWith('.pptx') ||
        lowerUrl.endsWith('.txt')) {
      return 'document';
    }

    // 压缩文件
    if (lowerUrl.endsWith('.zip') ||
        lowerUrl.endsWith('.rar') ||
        lowerUrl.endsWith('.7z') ||
        lowerUrl.endsWith('.tar') ||
        lowerUrl.endsWith('.gz')) {
      return 'archive';
    }

    return 'file';
  }

  /// 获取当前最优节点的基础URL
  static String getBaseUrl() {
    final currentOptimalNode = NodeManager.instance
        .getCurrentOptimalNode()
        .replaceAll('https://', '')
        .replaceAll('http://', '');
    return 'https://$currentOptimalNode';
  }

  /// 将完整URL转换为相对路径（用于存储）
  static String toRelativeUrl(String? url) {
    if (url == null || url.isEmpty) {
      return '';
    }

    final currentOptimalNode = NodeManager.instance
        .getCurrentOptimalNode()
        .replaceAll('https://', '')
        .replaceAll('http://', '');
    final baseUrlPattern = 'https://$currentOptimalNode';

    if (url.startsWith(baseUrlPattern)) {
      final relativePath = url.substring(baseUrlPattern.length);
      return relativePath.startsWith('/') ? relativePath : '/$relativePath';
    }

    return url;
  }
}
