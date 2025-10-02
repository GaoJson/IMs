import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:image_picker/image_picker.dart';
import 'package:common/common.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

var dio = Dio();

const xIpHeader = String.fromEnvironment('xIp', defaultValue: '');

class HttpUtil {
  HttpUtil._();

  /// 更新 Dio 的 baseUrl
  static void _updateDioBaseUrl() {
    dio.options.baseUrl = Config.imApiUrl;
    Logger.print('已更新 Dio baseUrl: ${dio.options.baseUrl}');
  }

  /// 动态更新 baseUrl（供 Config 调用）
  static void updateBaseUrl() {
    _updateDioBaseUrl();
  }

  static void init() {
    // add interceptors
    dio
      ..interceptors.add(PrettyDioLogger(
          requestHeader: kDebugMode,
          requestBody: kDebugMode,
          responseBody: kDebugMode,
          responseHeader: kDebugMode,
          maxWidth: 180))
      // ..interceptors.add(HttpFormatter())
      ..interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
        // Do something before request is sent
        return handler.next(options); //continue
        // 如果你想完成请求并返回一些自定义数据，你可以resolve一个Response对象 `handler.resolve(response)`。
        // 这样请求将会被终止，上层then会被调用，then中返回的数据将是你的自定义response.
        //
        // 如果你想终止请求并触发一个错误,你可以返回一个`DioError`对象,如`handler.reject(error)`，
        // 这样请求将被中止并触发异常，上层catchError会被调用。
      }, onResponse: (response, handler) {
        // Do something with response data
        return handler.next(response); // continue
        // 如果你想终止请求并触发一个错误,你可以 reject 一个`DioError`对象,如`handler.reject(error)`，
        // 这样请求将被中止并触发异常，上层catchError会被调用。
      }, onError: (DioError e, handler) {
        // Do something with response error
        return handler.next(e); //continue
        // 如果你想完成请求并返回一些自定义数据，可以resolve 一个`Response`,如`handler.resolve(response)`。
        // 这样请求将会被终止，上层then会被调用，then中返回的数据将是你的自定义response.
      }));

    // 配置dio实例
    _updateDioBaseUrl();
    dio.options.connectTimeout = const Duration(seconds: 30); //30s
    dio.options.receiveTimeout = const Duration(seconds: 30);
  }

  static String get operationID =>
      DateTime.now().millisecondsSinceEpoch.toString();

  ///
  static Future post(
    String path, {
    dynamic data,
    bool showErrorToast = true,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      data ??= {};
      data['operationID'] = operationID;
      options ??= Options();
      options.headers ??= {};
      options.headers!['operationID'] = operationID;
      if (xIpHeader.isNotEmpty) {
        options.headers!['X-Real-IP'] = xIpHeader;
      }

      var result = await dio.post<Map<String, dynamic>>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      var resp = ApiResp.fromJson(result.data!);
      if (resp.errCode == 0) {
        return resp.data;
      } else {
        if (showErrorToast) {
          IMViews.showToast(resp.errMsg);
          // toast(ApiError.getMsg(resp.errCode));
        }

        return Future.error(resp.errMsg);
      }
    } catch (error) {
      showErrorToast = showErrorToast && !kReleaseMode;

      if (error is DioError) {
        final errorMsg = '接口：$path  信息：${error.message}';
        if (showErrorToast) toast(errorMsg);
        return Future.error(errorMsg);
      }
      final errorMsg = '接口：$path  信息：${error.toString()}';
      if (showErrorToast) toast(errorMsg);
      return Future.error(error);
    }
  }

  /// fileType: file = "1",video = "2",picture = "3"
  static Future<String> uploadImageForMinio({
    required String path,
    bool compress = true,
  }) async {
    String fileName = path.substring(path.lastIndexOf("/") + 1);
    // final mf = await MultipartFile.fromFile(path, filename: fileName);
    String? compressPath;
    if (compress) {
      XFile? compressFile = await Utils.compressImageAndGetFile(File(path));
      compressPath = compressFile?.path;
      Logger.print('compressPath: $compressPath');
    }
    final bytes = await File(compressPath ?? path).readAsBytes();
    final mf = MultipartFile.fromBytes(bytes, filename: fileName);

    var formData = FormData.fromMap({
      'operationID': '${DateTime.now().millisecondsSinceEpoch}',
      'fileType': 1,
      'file': mf
    });

    var resp = await dio.post<Map<String, dynamic>>(
      "${Config.imApiUrl}/third/minio_upload",
      data: formData,
      options: Options(headers: {'token': DataSp.imToken}),
    );
    return resp.data?['data']['URL'];
  }

  static Future download(
    String url, {
    required String cachePath,
    CancelToken? cancelToken,
    Function(int count, int total)? onProgress,
  }) {
    return dio.download(
      url,
      cachePath,
      options: Options(receiveTimeout: const Duration(minutes: 10)),
      cancelToken: cancelToken,
      onReceiveProgress: onProgress,
    );
  }

  static Future saveUrlPicture(
    String url, {
    CancelToken? cancelToken,
    Function(int count, int total)? onProgress,
  }) async {
    return Permissions.storage(() async {
      try {
        final name = url.substring(url.lastIndexOf('/') + 1);
        final cachePath =
            await Utils.createTempFile(dir: 'picture', name: name);

        await download(
          url,
          cachePath: cachePath,
          cancelToken: cancelToken,
          onProgress: onProgress,
        );

        // 下载完成后保存到相册
        try {
          final result = await ImageGallerySaverPlus.saveFile(
            cachePath,
            isReturnPathOfIOS: true,
          );

          if (result != null &&
              (result['isSuccess'] == true || result['filePath'] != null)) {
            toast(StrRes.saveSuccessfully);
          } else {
            toast(StrRes.saveFailed);
          }
        } catch (e) {
          toast(StrRes.saveFailed);
        }
      } catch (e) {
        toast(StrRes.saveFailed);
      }
    });
  }

  static Future saveUrlVideo(
    String url, {
    CancelToken? cancelToken,
    Function(int count, int total)? onProgress,
  }) async {
    return Permissions.storage(() async {
      try {
        final name = url.substring(url.lastIndexOf('/') + 1);
        final cachePath = await Utils.createTempFile(dir: 'video', name: name);

        await download(
          url,
          cachePath: cachePath,
          cancelToken: cancelToken,
          onProgress: onProgress,
        );

        // 下载完成后保存到相册
        try {
          final result = await ImageGallerySaverPlus.saveFile(
            cachePath,
            isReturnPathOfIOS: true,
          );

          if (result != null &&
              (result['isSuccess'] == true || result['filePath'] != null)) {
            toast(StrRes.saveSuccessfully);
          } else {
            toast(StrRes.saveFailed);
          }
        } catch (e) {
          toast(StrRes.saveFailed);
        }
      } catch (e) {
        toast(StrRes.saveFailed);
      }
    });
  }
}
