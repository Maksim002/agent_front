import 'package:agent_flutter/network/storage/token_storage.dart';
import 'package:dio/dio.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/logging_interceptor.dart';

class DioClient {
  final String? apiKey;
  final bool requiresAuth;

  DioClient({
    this.apiKey,
    this.requiresAuth = false,
  });

  Dio create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://example.com/api',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          'Content-Type': 'application/json',
          if (apiKey != null) 'X-API-KEY': apiKey,
        },
      ),
    );

    // Логирование
    dio.interceptors.add(LoggingInterceptor());

    // Если нужен токен авторизации
    if (requiresAuth) {
      dio.interceptors.add(AuthInterceptor(TokenStorage()));
    }

    return dio;
  }
}