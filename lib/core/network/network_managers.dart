import 'package:dio/dio.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:get/get.dart';
// import 'package:alice/alice.dart';
import 'package:flutter/material.dart';
import '../../export_fastilne_user.dart';


class NetworkManagers extends GetxService {
  late Dio _dio;
  // late Alice alice;
  static const String baseUrl =
      'http://168.231.74.154/backend/laravel_project/fast-line-backend/public/api/';
  static const int _timeout = 100000; // 1 min

  void _initializeDio() {
    // Initialize Alice for HTTP inspection
    // alice = Alice(
    //   showNotification: true,
    //   showInspectorOnShake: true,
    //   showShareButton: true,
    //   navigatorKey: GlobalKey<NavigatorState>(),
    // );

    _dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: Duration(milliseconds: _timeout),
      receiveTimeout: Duration(milliseconds: _timeout),
      // responseType: ResponseType.json,
      // contentType: Headers.jsonContentType,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));

    // Add Alice interceptor first (for HTTP inspection)
    // _dio.interceptors.add(alice.getDioInterceptor());

    // Add logging interceptor
    _dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
      ),
    );

    // Add interceptors
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
       // EasyLoading.show(status: 'Loading...');

        // Only add token if custom option is set
        final withAuth = options.extra['withAuth'] ?? true;
        final withLoader = options.extra['withLoader'] ?? true; // 👈 new flag

        if (withLoader) {
          EasyLoading.show(status: 'Loading...');
        }

        if (withAuth) {
          final token = await SharedPreferencesHelper.getAuthToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
        }

        // // Add authorization token if needed
        // final token = await SharedPreferencesHelper.getAuthToken();
        // if (token != null && token.isNotEmpty) {
        //   options.headers['Authorization'] = 'Bearer $token';
        // }

        // 🔍 Log headers for debugging
        debugPrint('➡️ REQUEST HEADERS: ${options.headers}');
        debugPrint('➡️ REQUEST PATH: ${options.uri}');
        debugPrint('➡️ REQUEST METHOD: ${options.method}');
        debugPrint('➡️ REQUEST BODY: ${options.data}');
        return handler.next(options);
      },
      onResponse: (response, handler) {
        final withLoader = response.requestOptions.extra['withLoader'] ?? true;
        if (withLoader) {
          EasyLoading.dismiss();
        }
       // EasyLoading.dismiss();
        return handler.next(response);
      },
      onError: (DioException error, handler) {
        final withLoader = error.requestOptions.extra['withLoader'] ?? true;
        if (withLoader) {
          EasyLoading.dismiss();
        }
        // EasyLoading.dismiss();
        return handler.next(error);
      },
    ));
  }

  Future<dynamic> getRequest(
    String path, {
    Map<String, dynamic>? query,
    bool withAuth = true,
        bool withLoader = true, // 👈 new flag
  }) async {
    try {
      return await _dio.get(
        path,
        queryParameters: query,
        options: Options(
          extra: {'withAuth': withAuth,
            'withLoader': withLoader,
          },
        ),
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<dynamic> postRequest(
      String path,
      dynamic data,{
    bool withAuth = true,
        bool withLoader = true, // 👈 new flag
        bool isMultipart = false,
  }) async {
    try {
      return await _dio.post(
        path,
        data: data,
        options: Options(
          headers:
          isMultipart ? {'Content-Type': 'multipart/form-data'} : null,
          extra: {'withAuth': withAuth,
            'withLoader': withLoader,
          },
        ),
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Future<dynamic> postRequestWithMultiPart(
  //     String path,
  //     dynamic data,{
  //   bool withAuth = true,
  // }) async {
  //   try {
  //     return await _dio.post(
  //       path,
  //       data: data,
  //       options: Options(
  //         headers: {'Content-Type': 'multipart/form-data'},
  //         extra: {'withAuth': withAuth},
  //       ),
  //     );
  //   } on DioException catch (e) {
  //     throw _handleError(e);
  //   }
  // }
  Future<dynamic> deleteRequest(
      String path, {
        dynamic data,
        Map<String, dynamic>? query,
        bool withAuth = true,
      }) async {
    try {
      return await _dio.delete(
        path,
        data: data,
        queryParameters: query,
        options: Options(
          extra: {'withAuth': withAuth},
        ),
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }
  Future<dynamic> putRequest(
    String path, {
    dynamic data,
    bool isMultipart = false,
    Map<String, dynamic>? query, // ✅ new parameter for query string
        bool withAuth = true,
  }) async {
    try {
      return await _dio.put(
        path,
        data: data,
        queryParameters: query, // ✅ pass query parameters here
        options: Options(
          headers: isMultipart ? {'Content-Type': 'multipart/form-data'} : null,
          extra: {'withAuth': withAuth},
        ),
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(DioException error) {
    String errorMessage = 'Something went wrong';

    if (error.response != null) {
      switch (error.response?.statusCode) {
        case 400:
          errorMessage = error.response!.data['message'] ?? 'Bad request';
          break;
        case 401:
          errorMessage = 'Unauthorized';
          break;
        case 403:
          errorMessage = 'Forbidden';
          break;
        case 404:
          errorMessage = error.response!.data['message'] ?? 'Resource not found';
          break;
        case 500:
          errorMessage = 'Internal server error';
          break;
      }
    } else {
      errorMessage = error.message ?? 'Network error occurred';
    }

    return errorMessage;
  }

  // Add other methods as needed (DELETE, PATCH, etc.)

  /// Get Alice instance for manual inspection
  // Alice getAlice() => alice;

  /// Show Alice inspector manually
  // void showAliceInspector() {
  //   alice.showInspector();
  // }

  @override
  void onInit() {
    super.onInit();
    _initializeDio();
  }

  @override
  void onClose() {
    // Clean up when app closes
    _dio.close();
    super.onClose();
  }
}
