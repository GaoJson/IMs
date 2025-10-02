import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:common/common.dart';

class LoadingView {
  static final LoadingView singleton = LoadingView._();

  factory LoadingView() => singleton;

  LoadingView._();

  OverlayState? _overlayState;
  OverlayEntry? _overlayEntry;
  bool _isVisible = false;

  Future<T> wrap<T>({
    required Future<T> Function() asyncFunction,
    bool showing = true,
    Duration? timeout,
    String? timeoutMessage,
  }) async {
    await Future.delayed(1.milliseconds);
    if (showing) show();
    T data;
    try {
      if (timeout != null) {
        data = await asyncFunction().timeout(
          timeout,
          onTimeout: () {
            final message = timeoutMessage ?? StrRes.operationTimeout;
            throw TimeoutException(message, timeout);
          },
        );
      } else {
        data = await asyncFunction();
      }
    } on TimeoutException catch (e) {
      Logger.print('Operation timeout: ${e.message}');
      rethrow;
    } on Exception catch (e) {
      Logger.print('Operation failed: $e');
      rethrow;
    } catch (e) {
      Logger.print('Unexpected error: $e');
      rethrow;
    } finally {
      dismiss();
    }
    return data;
  }

  void show() async {
    if (_isVisible) return;
    _overlayState = Overlay.of(Get.overlayContext!);
    _overlayEntry = OverlayEntry(
      builder: (BuildContext context) => Container(
        width: MediaQuery.of(context).size.width,
        color: Colors.transparent,
        child: Center(
          child: SpinKitCircle(color: Styles.c_0089FF),
        ),
      ),
    );
    _isVisible = true;
    _overlayState?.insert(_overlayEntry!);
  }

  dismiss() async {
    if (!_isVisible) return;
    _overlayEntry?.remove();
    _isVisible = false;
  }
}
