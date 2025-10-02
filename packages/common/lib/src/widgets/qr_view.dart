import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:common/common.dart';

import 'qr_scan_box.dart';

class QrcodeView extends StatefulWidget {
  const QrcodeView({Key? key, this.onScan}) : super(key: key);
  final void Function(String data)? onScan;
  @override
  State<QrcodeView> createState() => _QrcodeViewState();
}

class _QrcodeViewState extends State<QrcodeView> with TickerProviderStateMixin {
  final _picker = ImagePicker();

  // Barcode? result;
  MobileScannerController controller = MobileScannerController();

  // Stream? stream;
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  AnimationController? _animationController;
  Timer? _timer;
  var scanArea = 300.0;
  var cutOutBottomOffset = 40.0;

  // In order to get hot reload to work we need to pause the camera if the platform
  // is android, or resume the camera if the platform is iOS.
  @override
  void reassemble() {
    super.reassemble();
    if (Platform.isAndroid) {
      controller.pause();
    } else if (Platform.isIOS) {
      controller.start();
    }
  }

  void _upState() {
    setState(() {});
  }

  @override
  void initState() {
    _initAnimation();
    controller.addListener(listener);
    super.initState();
  }

  @override
  void dispose() {
    // stream?.cancel();
    controller.dispose();
    _clearAnimation();
    super.dispose();
  }

  void _initAnimation() {
    _animationController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1000));
    _animationController!
      ..addListener(_upState)
      ..addStatusListener((state) {
        if (state == AnimationStatus.completed) {
          _timer = Timer(const Duration(seconds: 1), () {
            _animationController?.reverse(from: 1.0);
          });
        } else if (state == AnimationStatus.dismissed) {
          _timer = Timer(const Duration(seconds: 1), () {
            _animationController?.forward(from: 0.0);
          });
        }
      });
    _animationController!.forward(from: 0.0);
  }

  void _clearAnimation() {
    _timer?.cancel();
    if (_animationController != null) {
      _animationController?.dispose();
      _animationController = null;
    }
  }

  Future? _task;
  void _readImage() {
    _task ??= Permissions.photos(() async {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
      );
      if (null != image) {
        try {
          // final result = await QrCodeToolsPlugin.decodeFrom(image.path);
          final result = await controller.analyzeImage(image.path);
          // final result = await RScan.scanImagePath(image.path);
          final i = result?.barcodes.firstOrNull?.rawValue;
          if (i == null) return;
          _parse(i);
        } catch (e) {
          Logger.print('$e');
        }
      }
    })
      ..whenComplete(() => _task = null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: <Widget>[
          _buildQrView(),
          _scanOverlay(),
          _buildBackView(),
          _buildTools(),
        ],
      ),
    );
  }

  Widget _buildTools() => Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          margin: const EdgeInsets.only(bottom: 40),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () => _readImage(),
                child: Container(
                  width: 45,
                  height: 45,                  alignment: Alignment.center,
                  child: Image.asset(
                    "assets/images/tool_img.png",
                    width: 35,                    height: 35,                    color: Colors.white54,
                    package: 'common',
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  controller.toggleTorch();
                },
                child: Container(
                  width: 80,                  height: 80,                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(40)),
                    border: Border.all(color: Colors.white30, width: 12),
                  ),
                  alignment: Alignment.center,
                  child: AnimatedBuilder(
                    animation: controller,
                    builder: (context, child) {
                      if (controller.value.torchState == TorchState.on) {
                        return flashOpen;
                      } else {
                        return flashClose;
                      }
                      // return snapshot.data == true ? flashOpen : flashClose;
                    },
                  ),
                ),
              ),
              const SizedBox(width: 45, height: 45),
            ],
          ),
        ),
      );

  final flashOpen = Image.asset(
    "assets/images/tool_flashlight_open.png",
    width: 35,    height: 35,    color: Colors.white,
    package: 'common',
  );
  final flashClose = Image.asset(
    "assets/images/tool_flashlight_close.png",
    width: 35,    height: 35,    color: Colors.white,
    package: 'common',
  );

  Widget _scanOverlay() => Align(
        alignment: Alignment.center,
        child: Container(
          padding: EdgeInsets.only(bottom: cutOutBottomOffset * 2),
          child: CustomPaint(
            size: Size(scanArea, scanArea),
            painter: QrScanBoxPainter(
              boxLineColor: Colors.cyanAccent,
              animationValue: _animationController?.value ?? 0,
              isForward:
                  _animationController?.status == AnimationStatus.forward,
            ),
          ),
        ),
      );

  Widget _buildBackView() => Positioned(
        top: 44,        left: 22,        child: IconButton(
          onPressed: () => Get.back(),
          icon: ImageRes.backBlack.toImage
            ..width = 24
            ..height = 24
            ..color = Colors.white,
        ),
      );

  Widget _buildQrView() {
    return MobileScanner(
      key: qrKey,
      controller: controller,
    );
  }

  void listener() {
    controller.barcodes.listen((code) {
      final first = code.barcodes.firstOrNull;
      if (first != null) {
       Logger.print("....x${first.geoPoint?.latitude}, ${first.geoPoint?.longitude}");
        _parse(first.rawValue);
      }
    });
  }

  Object? _key;
  void _parse(String? url) async {
    if (url == null) return;
    if (_key != null) return;
    if (!mounted) return;
    _key = 1;

    try {
      controller.pause();
      await Future.delayed(const Duration(milliseconds: 1000));
      assert(PackageBridge.scanBridge != null);
      if (widget.onScan case var onScan?) {
        onScan(url);
      } else if (PackageBridge.scanBridge?.resolveUrl(url) != true) {
        IMViews.showToast(Tr.unrecognized);
        controller.start();
      }
    } catch (_) {}

    Timer(const Duration(milliseconds: 300), () {
      _key = null;
    });
  }

  // void _parse(String? result) async {
  //   if (null != result) {
  //     controller.pause();
  //     if (result.startsWith(Config.friendScheme)) {
  //       var userID = result.substring(Config.friendScheme.length);
  //       PackageBridge.scanBridge?.scanOutUserID(userID);
  //       // AppNavigator.startFriendInfoFromScan(info: UserInfo(userID: uid));
  //     } else if (result.startsWith(Config.groupScheme)) {
  //       var groupID = result.substring(Config.groupScheme.length);
  //       PackageBridge.scanBridge?.scanOutGroupID(groupID);
  //       // AppNavigator.startSearchAddGroupFromScan(info: GroupInfo(groupID: gid));
  //     } else if (Utils.isUrlValid(result)) {
  //       final uri = Uri.parse(Uri.encodeFull(result));
  //       if (!await launchUrl(uri)) {
  //         // throw Exception('Could not launch $uri');
  //         IMViews.showToast(Tr.unrecognized);
  //         controller.start();
  //       }
  //     } else {
  //       Get.back(result: result);
  //       IMViews.showToast('${Tr.scanResult}$result');
  //     }
  //   } else {
  //     Get.back();
  //     IMViews.showToast(Tr.unrecognized);
  //   }
  // }
}
