import 'package:dio/dio.dart';

class ApiKeyInterceptor extends Interceptor {
  final String apiKey;

  ApiKeyInterceptor({required this.apiKey});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final cleanKey = apiKey.trim();
    if (cleanKey.isNotEmpty) {
      options.headers['X-Goog-Api-Key'] = cleanKey;
    }
    super.onRequest(options, handler);
  }
}
