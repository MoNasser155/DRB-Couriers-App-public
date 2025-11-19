// ignore_for_file: depend_on_referenced_packages

import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart'; // for kDebugMode
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioFactory {
  DioFactory._();

  /// Creates a configured Dio instance.
  /// If [baseUrl] is provided it will be set on the Dio BaseOptions.
  static Dio createDio({String? baseUrl}) {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl ?? '',
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
        sendTimeout: const Duration(seconds: 60),
        headers: {
          'Content-Type': 'application/json',
          'responseMimeType': 'application/json',
          // 'Authorization': 'Bearer your_token',
        },
      ),
    );

    // Add pretty logger only in debug mode
    if (kDebugMode) {
      dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseHeader: false,
          responseBody: true,
          error: true,
          compact: false,
          maxWidth: 120,
        ),
      );
    } else {
      // Minimal logging for non-debug (optional)
      dio.interceptors.add(_buildLoggingInterceptor());
    }

    return dio;
  }

  /// Lightweight logger for non-debug environments (keeps essential logs).
  static InterceptorsWrapper _buildLoggingInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) {
        log(
          '[DIO] Request => ${options.method} ${options.uri}\n'
          'Headers: ${options.headers}',
          name: 'DioLogger',
        );
        handler.next(options);
      },
      onResponse: (response, handler) {
        log(
          '[DIO] Response => ${response.statusCode} ${response.requestOptions.uri}',
          name: 'DioLogger',
        );
        handler.next(response);
      },
      onError: (DioException error, handler) {
        log(
          '[DIO] Error => ${error.response?.statusCode} ${error.requestOptions.uri}\n'
          'Message: ${error.message}',
          name: 'DioLogger',
          error: error,
        );
        handler.next(error);
      },
    );
  }
}
