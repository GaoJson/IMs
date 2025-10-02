import 'dart:io';

import 'package:common/common.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

class Config {
  //初始化全局信息
  static Future init(Function() runApp, {bool? isDev}) async {
    WidgetsFlutterBinding.ensureInitialized();
    try {
      final path = (await getApplicationDocumentsDirectory()).path;
      cachePath = '$path/';
      await DataSp.init();
      await Hive.initFlutter(path);
      // await SpeechToTextUtil.instance.initSpeech();

      // 先初始化节点管理器，确保环境配置正确
      await _initOptimalNode(isDev: isDev);

      // 再初始化HttpUtil，这样能获取到正确的baseUrl
      HttpUtil.init();
    } catch (_) {
      Logger.print(_);
    }

    // 设置屏幕方向
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    // 状态栏透明（Android）
    var brightness = Platform.isAndroid ? Brightness.dark : Brightness.light;
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarBrightness: brightness,
      statusBarIconBrightness: brightness,
    ));

    runApp();
  }

  /// 初始化最优节点选择
  static Future<void> _initOptimalNode({bool? isDev}) async {
    try {
      Logger.print('开始初始化节点管理器...');

      // 尝试从节点切换控制器获取环境设置
      bool? envFromController;
      try {
        // 这里需要动态导入，避免循环依赖
        // 先使用传入的参数，如果没有则尝试从编译时环境获取
        envFromController = isDev;
      } catch (e) {
        Logger.print('无法获取节点切换控制器的环境设置: $e');
      }

      // 初始化节点管理器，传入isDev参数（如果为null则使用false作为默认值）
      await NodeManager.instance.init(isDev: envFromController ?? false);

      // 等待一个短暂时间，确保NodeManager完全初始化
      await Future.delayed(Duration(milliseconds: 100));

      Logger.print('节点管理器初始化完成，当前环境: ${NodeManager.getCurrentEnvName()}');

      // 自动选择最优节点（后台异步进行，不阻塞应用启动）
      _selectOptimalNodeInBackground();

      // 同时在后台选择最优钱包节点
      _selectOptimalWalletNodesInBackground();
    } catch (e) {
      Logger.print('初始化节点管理器失败: $e');
    }
  }

  /// 在后台异步选择最优节点
  static void _selectOptimalNodeInBackground() {
    Future.delayed(Duration(milliseconds: 500), () async {
      try {
        Logger.print('开始后台选择最优节点...');
        final optimalNode = await NodeManager.instance.autoSelectOptimalNode();
        Logger.print('后台选择最优节点完成: $optimalNode');

        // 更新当前主机配置
        _updateHostConfiguration(optimalNode);
      } catch (e) {
        Logger.print('后台选择最优节点失败: $e');
      }
    });
  }

  /// 在后台异步选择最优钱包节点
  static void _selectOptimalWalletNodesInBackground() {
    Future.delayed(Duration(milliseconds: 800), () async {
      try {
        Logger.print('开始后台选择最优钱包节点...');
        await NodeManager.updateWalletNodes();
        Logger.print('后台选择最优钱包节点完成');

        // 通知相关组件更新钱包节点
        _notifyWalletNodesChanged();
      } catch (e) {
        Logger.print('后台选择最优钱包节点失败: $e');
      }
    });
  }

  /// 更新主机配置
  static void _updateHostConfiguration(String optimalDomain) {
    try {
      // 移除 https:// 前缀并更新动态主机
      final cleanHost =
          optimalDomain.replaceAll('https://', '').replaceAll('http://', '');
      _dynamicHost = cleanHost;

      Logger.print('已更新动态主机配置为: $cleanHost');
      Logger.print('当前生效主机: ${_host}');

      // 可以在这里通知其他组件主机已更新
      // 例如更新 HttpUtil 的 baseUrl
      _notifyHostChanged();
    } catch (e) {
      Logger.print('更新主机配置失败: $e');
    }
  }

  /// 通知主机配置已变更
  static void _notifyHostChanged() {
    try {
      // 更新 HttpUtil 的 baseUrl
      HttpUtil.updateBaseUrl();
      Logger.print('已通知 HttpUtil 更新 baseUrl');
    } catch (e) {
      Logger.print('通知主机变更失败: $e');
    }
  }

  /// 通知钱包节点配置已变更
  static void _notifyWalletNodesChanged() {
    try {
      Logger.print('钱包节点配置已更新');
      Logger.print('当前钱包API节点: ${NodeManager.getCurrentWalletApi()}');
      Logger.print('当前钱包文件节点: ${NodeManager.getCurrentWalletFile()}');

      // 注意：由于dio.dart和wallet_dio.dart使用了getter方式动态获取baseUrl，
      // 所以不需要显式通知更新，下次访问时自动使用新的节点
    } catch (e) {
      Logger.print('通知钱包节点变更失败: $e');
    }
  }

  /// 手动更新主机（供节点切换界面使用）
  static void updateHostManually(String newHost) {
    _updateHostConfiguration(newHost);
  }

  /// 获取当前生效的主机
  static String getCurrentHost() {
    return _host;
  }

  /// 清除动态主机配置，恢复到默认值
  static void resetToDefaultHost() {
    _dynamicHost = null;
    Logger.print('已恢复到默认主机: $_host');
    _notifyHostChanged();
  }

  static late String cachePath;
  // static const uiW = 375.0;
  // static const uiH = 812.0;
  static const uiW = 390.0;
  static const uiH = 844.0;

  /// 全局字体size
  static const double textScaleFactor = 1.0;

  static const mapKey = 'XKFBZ-JR3K5-GVWII-ILL6Z-NSZHE-WOFVI';

  /// 二维码：scheme
  static const friendScheme = "chat.qqlink.top/addFriend/";
  static const groupScheme = "chat.qqlink.top/joinGroup/";

  /// ip - 根据环境动态获取默认主机
  static String get _defaultHost {
    try {
      // 优先使用编译时参数
      const envHost = String.fromEnvironment('baseIp', defaultValue: '');
      if (envHost.isNotEmpty) {
        return envHost;
      }

      // 根据NodeManager的环境设置选择默认主机
      if (NodeManager.getCurrentEnv()) {
        return "chat.qqlink.io"; // 测试环境
      } else {
        return "chat.qqlink.top"; // 正式环境
      }
    } catch (e) {
      // NodeManager未初始化或失败，默认使用正式环境
      return "chat.qqlink.top";
    }
  }

  /// 动态主机配置（由NodeManager管理）
  static String? _dynamicHost;

  /// 获取当前主机
  static String get _host {
    try {
      // 优先使用NodeManager选择的最优节点
      if (_dynamicHost != null) {
        return _dynamicHost!;
      }

      // 尝试从 NodeManager 获取当前最优节点
      final optimalNode = NodeManager.getCurrentNode();
      if (optimalNode.isNotEmpty) {
        // 移除 https:// 前缀
        final cleanHost =
            optimalNode.replaceAll('https://', '').replaceAll('http://', '');
        _dynamicHost = cleanHost;
        return cleanHost;
      }
    } catch (e) {
      // NodeManager 尚未初始化或失败，使用默认值
    }

    // 如果都获取不到，使用默认主机
    return _defaultHost;
  }

  static const _ipRegex =
      '((2[0-4]\\d|25[0-5]|[01]?\\d\\d?)\\.){3}(2[0-4]\\d|25[0-5]|[01]?\\d\\d?)';

  static bool get _isIP => RegExp(_ipRegex).hasMatch(_host);

  /// 服务器IP
  static String get serverIp {
    String? ip;
    var server = DataSp.getServerConfig();
    if (null != server) {
      ip = server['serverIP'];
      Logger.print('缓存serverIP: $ip');
    }

    // 如果没有缓存配置，尝试从节点管理器获取
    if (ip == null) {
      try {
        final optimalNode = NodeManager.instance.getCurrentOptimalNode();
        Logger.print('使用最优节点: $optimalNode');
        return optimalNode;
      } catch (e) {
        Logger.print('获取最优节点失败: $e');
      }
    }

    return ip ?? _host;
  }

  /// 登录注册手机验 证服务器地址
  /// $apiScheme://$host/chat/
  /// $apiScheme://$host:10008
  /// 端口：10008
  static String get appAuthUrl {
    String? url;
    var server = DataSp.getServerConfig();
    if (null != server) {
      url = server['authUrl'];
      Logger.print('缓存authUrl: $url');
    }
    // to b
    // return url ??
    //     (_isIP ? "http://$_host:10010" : "https://$_host/organization");
    // to c
    return url ?? (_isIP ? "http://$_host:10008" : "https://$_host/chat");
  }

  /// IM sdk api地址
  /// $apiScheme://$host/api/
  /// $apiScheme://$host:10002
  /// 端口：10002
  static String get imApiUrl {
    String? url;
    var server = DataSp.getServerConfig();
    if (null != server) {
      url = server['apiUrl'];
      Logger.print('缓存apiUrl: $url');
    }
    return url ?? (_isIP ? 'http://$_host:10002' : "https://$_host/api");
  }

  /// IM ws 地址
  /// $socketScheme://$host/msg_gateway
  /// $socketScheme://$host:10001
  /// 端口：10001
  static String get imWsUrl {
    String? url;
    var server = DataSp.getServerConfig();
    if (null != server) {
      url = server['wsUrl'];
      Logger.print('缓存wsUrl: $url');
    }
    return url ?? (_isIP ? "ws://$_host:10001" : "wss://$_host/msg_gateway");
  }

  // ========== 环境切换相关方法 ==========

  /// 获取当前环境状态
  static bool get isDev {
    try {
      return NodeManager.getCurrentEnv();
    } catch (e) {
      Logger.print('获取环境状态失败: $e');
      return false;
    }
  }

  /// 获取当前环境名称
  static String get environmentName {
    try {
      return NodeManager.getCurrentEnvName();
    } catch (e) {
      return '正式环境';
    }
  }
}
