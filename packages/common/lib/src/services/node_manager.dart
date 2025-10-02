import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/logger.dart';
import '../res/strings.dart'; // 添加导入以使用StrRes

class NodeManager {
  static NodeManager? _instance;
  static NodeManager get instance => _instance ??= NodeManager._();
  NodeManager._();

  static const String _selectedNodeKey = 'selected_optimal_node';
  static const String _nodeListCacheKey = 'cached_node_list';
  static const String _lastOptimalTestKey = 'last_optimal_test_time';
  
  // 钱包相关缓存key
  static const String _selectedWalletApiKey = 'selected_wallet_api_node';
  static const String _selectedWalletFileKey = 'selected_wallet_file_node';
  static const String _walletApiListCacheKey = 'cached_wallet_api_list';
  static const String _walletFileListCacheKey = 'cached_wallet_file_list';
  // 移除环境缓存key，环境完全由外部控制
  
  // 缓存有效期：6小时
  static const Duration _cacheValidDuration = Duration(hours: 6);
  
  late SharedPreferences _prefs;
  String? _currentOptimalNode;
  
  // 钱包相关节点
  String? _currentWalletApiNode;
  String? _currentWalletFileNode;
  
  // 当前环境状态（由外部控制）
  bool _currentEnvironment = false;
  
  /// 初始化节点管理器（必须传入环境参数）
  Future<void> init({required bool isDev}) async {
    _prefs = await SharedPreferences.getInstance();
    
    // 设置当前环境（完全由外部控制）
    _currentEnvironment = isDev;
    Logger.print('NodeManager初始化，环境: ${isDev ? StrRes.testEnvironment : StrRes.productionEnvironment}');
    
    _currentOptimalNode = _prefs.getString(_selectedNodeKey);
    
    // 初始化钱包节点
    _currentWalletApiNode = _prefs.getString(_selectedWalletApiKey) ?? _getDefaultWalletApiNode();
    _currentWalletFileNode = _prefs.getString(_selectedWalletFileKey) ?? _getDefaultWalletFileNode();
  }

  /// 判断当前是否为测试环境
  bool get _isTestEnvironment {
    return _currentEnvironment;
  }

  /// 获取对应环境的配置文件URL
  String get _configUrl {
    const baseUrl = 'https://qqlink.obs.ap-southeast-3.myhuaweicloud.com';
    if (_isTestEnvironment) {
      return '$baseUrl/configTest.txt';
    } else {
      return '$baseUrl/config.txt';
    }
  }
  
  /// 获取默认的钱包API节点
  String _getDefaultWalletApiNode() {
    if (_isTestEnvironment) {
      return 'https://api.wallet8.top'; // 测试环境默认
    } else {
      return 'https://api.wallet8.top'; // 正式环境默认
    }
  }
  
  /// 获取默认的钱包文件节点
  String _getDefaultWalletFileNode() {
    if (_isTestEnvironment) {
      return 'https://file.wallet8.top'; // 测试环境默认
    } else {
      return 'https://file.wallet8.top'; // 正式环境默认
    }
  }

  /// 获取对应环境的默认节点
  String get _defaultNode {
    if (_isTestEnvironment) {
      return 'chat.qqlink.io';  // 测试环境默认节点
    } else {
      return 'chat.qqlink.top'; // 正式环境默认节点
    }
  }

  /// 检查缓存是否有效
  bool _isCacheValid() {
    final lastTestTime = _prefs.getInt(_lastOptimalTestKey);
    if (lastTestTime == null) return false;
    
    final cacheTime = DateTime.fromMillisecondsSinceEpoch(lastTestTime);
    final now = DateTime.now();
    return now.difference(cacheTime) < _cacheValidDuration;
  }

  /// 获取当前最优节点
  String getCurrentOptimalNode() {
    return _currentOptimalNode ?? _defaultNode;
  }

  /// 从远程配置文件获取节点列表
  Future<List<String>> _fetchNodeListFromConfig() async {
    try {
      final configUrl = _configUrl;
      Logger.print('开始从远程获取节点配置: $configUrl (${_isTestEnvironment ? "测试环境" : "正式环境"})');
      
      final response = await http.get(Uri.parse(configUrl)).timeout(
        Duration(seconds: 10),
        onTimeout: () {
          throw Exception('获取配置文件超时');
        },
      );
      
      if (response.statusCode == 200) {
        final content = response.body.trim();
        if (content.isEmpty) {
          throw Exception('配置文件为空');
        }
        
        // 按行分割并过滤空行
        final lines = content.split('\n')
            .map((line) => line.trim())
            .where((line) => line.isNotEmpty)
            .toList();
        
        Logger.print('获取到配置行: $lines');
        
        if (lines.isEmpty) {
          throw Exception('解析到的配置列表为空');
        }
        
        // 解析配置格式：聊天域名,钱包域名
        final nodes = <String>[];
        final walletApiNodes = <String>[];
        final walletFileNodes = <String>[];
        
        for (final line in lines) {
          final parts = line.split(',');
          if (parts.length >= 2) {
            final chatDomain = parts[0].trim();
            final walletDomain = parts[1].trim();
            
            // 添加完整的URL
            nodes.add('https://chat.$chatDomain');
            walletApiNodes.add('https://api.$walletDomain');
            walletFileNodes.add('https://file.$walletDomain');
          }
        }
        
        Logger.print('成功解析节点列表:');
        Logger.print('聊天节点: $nodes');
        Logger.print('钱包API节点: $walletApiNodes');
        Logger.print('钱包文件节点: $walletFileNodes');
        
        if (nodes.isEmpty) {
          throw Exception('解析到的节点列表为空');
        }
        
        // 缓存钱包节点列表
        await _prefs.setStringList(_walletApiListCacheKey, walletApiNodes);
        await _prefs.setStringList(_walletFileListCacheKey, walletFileNodes);
        
        // 缓存节点列表
        await _prefs.setStringList(_nodeListCacheKey, nodes);
        
        return nodes;
      } else {
        throw Exception('获取配置文件失败: HTTP ${response.statusCode}');
      }
    } catch (e) {
      Logger.print('获取远程节点配置失败: $e');
      
      // 尝试使用缓存的节点列表
      final cachedNodes = _prefs.getStringList(_nodeListCacheKey);
      if (cachedNodes != null && cachedNodes.isNotEmpty) {
        Logger.print('使用缓存的节点列表: $cachedNodes');
        return cachedNodes;
      }
      
      // 返回对应环境的默认节点作为备用
      Logger.print('使用默认节点: $_defaultNode');
      return [_defaultNode];
    }
  }

  /// 测试单个节点的延迟
  Future<int> _testNodeLatency(String domain) async {
    try {
      final nodeUrl = 'https://$domain';
      Logger.print('开始ping测试节点: $domain');
      
      final stopwatch = Stopwatch()..start();
      
      // 直接ping域名进行连接测试
      final response = await http.head(
        Uri.parse(nodeUrl),
        headers: {'User-Agent': 'QQLink-NodeManager/1.0'},
      ).timeout(
        Duration(seconds: 5),
        onTimeout: () {
          throw Exception('连接超时');
        },
      );
      
      stopwatch.stop();
      final latency = stopwatch.elapsedMilliseconds;
      
      Logger.print('节点 $domain ping测试完成，延迟: ${latency}ms，状态码: ${response.statusCode}');
      return latency;
      
    } catch (e) {
      Logger.print('ping测试节点 $domain 失败: $e');
      return 999999; // 异常值
    }
  }

  /// 测试所有节点并选择最优节点
  Future<String> _selectOptimalNode(List<String> domains) async {
    Logger.print('开始测试所有节点延迟...');
    
    final results = <String, int>{};
    
    // 并发测试所有节点的延迟
    final futures = domains.map((domain) async {
      final latency = await _testNodeLatency(domain);
      results[domain] = latency;
      return {
        'domain': domain,
        'latency': latency,
      };
    });
    
    await Future.wait(futures);
    
    // 找出延迟最小且可用的节点
    String? optimalNode;
    int minLatency = 999999;
    
    for (final entry in results.entries) {
      final domain = entry.key;
      final latency = entry.value;
      
      if (latency < minLatency && latency < 5000) { // 延迟小于5秒才算可用
        minLatency = latency;
        optimalNode = domain;
      }
    }
    
    // 如果没有找到可用节点，使用默认节点
    if (optimalNode == null) {
      Logger.print('未找到可用节点，使用默认节点: $_defaultNode');
      optimalNode = _defaultNode;
    } else {
      Logger.print('选择最优节点: $optimalNode (延迟: ${minLatency}ms)');
    }
    
    return optimalNode;
  }

  /// 自动选择最优节点（带缓存机制）
  Future<String> autoSelectOptimalNode({bool forceRefresh = false}) async {
    try {
      // 如果不强制刷新且缓存有效，直接返回当前节点
      if (!forceRefresh && _isCacheValid() && _currentOptimalNode != null) {
        Logger.print('使用缓存的最优节点: $_currentOptimalNode');
        return _currentOptimalNode!;
      }
      
      Logger.print('开始自动选择最优节点...');
      
      // 获取节点列表
      final domains = await _fetchNodeListFromConfig();
      
      // 测试并选择最优节点
      final optimalNode = await _selectOptimalNode(domains);
      
      // 保存选择结果
      _currentOptimalNode = optimalNode;
      await _prefs.setString(_selectedNodeKey, optimalNode);
      await _prefs.setInt(_lastOptimalTestKey, DateTime.now().millisecondsSinceEpoch);
      
      Logger.print('最优节点选择完成: $optimalNode');
      return optimalNode;
      
    } catch (e) {
      Logger.print('自动选择最优节点失败: $e');
      
      // 失败时返回当前节点或默认节点
      final fallbackNode = _currentOptimalNode ?? _defaultNode;
      Logger.print('使用备用节点: $fallbackNode');
      return fallbackNode;
    }
  }

  /// 检查当前节点是否可用，不可用时自动切换
  Future<String> ensureNodeAvailable() async {
    final currentNode = getCurrentOptimalNode();
    
    // 测试当前节点
    final latency = await _testNodeLatency(currentNode);
    
    if (latency < 5000) { // 当前节点可用
      Logger.print('当前节点 $currentNode 可用 (延迟: ${latency}ms)');
      return currentNode;
    } else {
      Logger.print('当前节点 $currentNode 不可用，开始重新选择最优节点...');
      return await autoSelectOptimalNode(forceRefresh: true);
    }
  }

  /// 手动设置节点
  Future<void> setManualNode(String domain) async {
    _currentOptimalNode = domain;
    await _prefs.setString(_selectedNodeKey, domain);
    Logger.print('手动设置节点: $domain');
  }

  /// 清除缓存
  Future<void> clearCache() async {
    await _clearAllCache();
    _currentOptimalNode = null;
    _currentWalletApiNode = null;
    _currentWalletFileNode = null;
    Logger.print('所有节点缓存已清除');
  }

  /// 静态方法：确保当前节点可用，如果不可用则自动切换
  /// 这个方法可以在任何需要网络请求的地方调用
  static Future<String> ensureCurrentNodeAvailable() async {
    try {
      return await instance.ensureNodeAvailable();
    } catch (e) {
      Logger.print('确保节点可用失败: $e');
      return instance.getCurrentOptimalNode();
    }
  }

  /// 静态方法：获取当前最优节点
  static String getCurrentNode() {
    try {
      return instance.getCurrentOptimalNode();
    } catch (e) {
      Logger.print('获取当前节点失败: $e');
      return instance._defaultNode;
    }
  }

  /// 静态方法：强制刷新最优节点
  static Future<String> forceRefreshOptimalNode() async {
    try {
      return await instance.autoSelectOptimalNode(forceRefresh: true);
    } catch (e) {
      Logger.print('强制刷新最优节点失败: $e');
      return instance.getCurrentOptimalNode();
    }
  }
  
  // ========== 钱包域名相关方法 ==========
  
  /// 获取当前钱包API节点
  String getCurrentWalletApiNode() {
    return _currentWalletApiNode ?? _getDefaultWalletApiNode();
  }
  
  /// 获取当前钱包文件节点
  String getCurrentWalletFileNode() {
    return _currentWalletFileNode ?? _getDefaultWalletFileNode();
  }
  
  /// 获取钱包API节点列表
  Future<List<String>> getWalletApiNodes() async {
    List<String> cachedList = _prefs.getStringList(_walletApiListCacheKey) ?? [];
    
    if (cachedList.isEmpty || !_isCacheValid()) {
      // 如果缓存为空或过期，刷新配置
      await _fetchNodeListFromConfig();
      cachedList = _prefs.getStringList(_walletApiListCacheKey) ?? [];
    }
    
    return cachedList.isEmpty ? [_getDefaultWalletApiNode()] : cachedList;
  }
  
  /// 获取钱包文件节点列表
  Future<List<String>> getWalletFileNodes() async {
    List<String> cachedList = _prefs.getStringList(_walletFileListCacheKey) ?? [];
    
    if (cachedList.isEmpty || !_isCacheValid()) {
      // 如果缓存为空或过期，刷新配置
      await _fetchNodeListFromConfig();
      cachedList = _prefs.getStringList(_walletFileListCacheKey) ?? [];
    }
    
    return cachedList.isEmpty ? [_getDefaultWalletFileNode()] : cachedList;
  }
  
  /// 手动设置钱包API节点
  Future<void> setWalletApiNode(String node) async {
    _currentWalletApiNode = node;
    await _prefs.setString(_selectedWalletApiKey, node);
    Logger.print('手动设置钱包API节点: $node');
  }
  
  /// 手动设置钱包文件节点
  Future<void> setWalletFileNode(String node) async {
    _currentWalletFileNode = node;
    await _prefs.setString(_selectedWalletFileKey, node);
    Logger.print('手动设置钱包文件节点: $node');
  }
  
  /// 选择最优钱包节点
  Future<void> selectOptimalWalletNodes() async {
    try {
      final apiNodes = await getWalletApiNodes();
      final fileNodes = await getWalletFileNodes();
      
      // 测试API节点
      String bestApiNode = _getDefaultWalletApiNode();
      int bestApiLatency = 999999;
      
      for (final node in apiNodes) {
        final latency = await _testNodeLatency(node);
        if (latency < bestApiLatency) {
          bestApiLatency = latency;
          bestApiNode = node;
        }
      }
      
      // 测试文件节点
      String bestFileNode = _getDefaultWalletFileNode();
      int bestFileLatency = 999999;
      
      for (final node in fileNodes) {
        final latency = await _testNodeLatency(node);
        if (latency < bestFileLatency) {
          bestFileLatency = latency;
          bestFileNode = node;
        }
      }
      
      // 设置最优节点
      await setWalletApiNode(bestApiNode);
      await setWalletFileNode(bestFileNode);
      
      Logger.print('最优钱包节点选择完成:');
      Logger.print('API节点: $bestApiNode (延迟: ${bestApiLatency}ms)');
      Logger.print('文件节点: $bestFileNode (延迟: ${bestFileLatency}ms)');
      
    } catch (e) {
      Logger.print('选择最优钱包节点失败: $e');
    }
  }
  
  // ========== 环境切换方法 ==========
  
  /// 获取当前环境状态
  bool getCurrentEnvironment() {
    return _currentEnvironment;
  }
  
  /// 清理所有缓存
  Future<void> _clearAllCache() async {
    await _prefs.remove(_selectedNodeKey);
    await _prefs.remove(_nodeListCacheKey);
    await _prefs.remove(_lastOptimalTestKey);
    await _prefs.remove(_selectedWalletApiKey);
    await _prefs.remove(_selectedWalletFileKey);
    await _prefs.remove(_walletApiListCacheKey);
    await _prefs.remove(_walletFileListCacheKey);
    Logger.print('已清理所有节点缓存');
  }
  
  // ========== 静态方法（供外部调用） ==========
  
  /// 静态方法：获取当前钱包API节点
  static String getCurrentWalletApi() {
    try {
      return instance.getCurrentWalletApiNode();
    } catch (e) {
      Logger.print('获取当前钱包API节点失败: $e');
      return instance._getDefaultWalletApiNode();
    }
  }
  
  /// 静态方法：获取当前钱包文件节点
  static String getCurrentWalletFile() {
    try {
      return instance.getCurrentWalletFileNode();
    } catch (e) {
      Logger.print('获取当前钱包文件节点失败: $e');
      return instance._getDefaultWalletFileNode();
    }
  }
  
  /// 静态方法：更新钱包节点配置
  static Future<void> updateWalletNodes() async {
    try {
      await instance.selectOptimalWalletNodes();
    } catch (e) {
      Logger.print('更新钱包节点配置失败: $e');
    }
  }
  
  /// 静态方法：获取当前环境状态
  static bool getCurrentEnv() {
    try {
      return instance.getCurrentEnvironment();
    } catch (e) {
      Logger.print('获取当前环境状态失败: $e');
      return false; // 默认正式环境
    }
  }
  
  
  /// 静态方法：获取环境名称
  static String getCurrentEnvName() {
    try {
      return instance.getCurrentEnvironment() ? StrRes.testEnvironment : StrRes.productionEnvironment;
    } catch (e) {
      return StrRes.productionEnvironment;
    }
  }
}
