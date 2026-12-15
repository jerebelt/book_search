import 'package:book_search/network/api_key_interceptor.dart';
import 'package:book_search/network/error_interceptor.dart';
import 'package:book_search/network/network_exceptions.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class DioClient {
  late final Dio _dio;

  DioClient({required String baseUrl, required String apiKey}) {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _dio.interceptors.addAll([
      ApiKeyInterceptor(apiKey: apiKey),
      ErrorInterceptor(),
      if (kDebugMode)
        LogInterceptor(
          requestBody: true,
          responseBody: true,
          requestHeader: true,
          responseHeader: true,
          request: true,
          error: true,
          logPrint: (object) => debugPrint(object.toString()),
        ),
    ]);
  }
  Future<T> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
  }) async {
    final sanitizedParams = queryParameters != null
        ? Map<String, dynamic>.from(queryParameters)
        : null;

    if (sanitizedParams != null && sanitizedParams.containsKey('q')) {
      final qValue = sanitizedParams['q'];
      if (qValue == null || (qValue is String && qValue.trim().isEmpty)) {
        sanitizedParams['q'] = "''";
      }
    }
    try {
      final response = await _dio.get<T>(
        path,
        queryParameters: sanitizedParams,
        cancelToken: cancelToken,
      );

      return response.data as T;
    } on DioException catch (e) {
      if (e.error is NetworkException) {
        throw e.error as NetworkException;
      }
      throw const NetworkException(
        message: 'Error desconocido al realizar GET',
      );
    }
  }
}
