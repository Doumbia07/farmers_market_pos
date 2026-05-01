import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiClient {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: dotenv.env['API_BASE_URL']!,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {'Content-Type': 'application/json'},
    ),
  )..interceptors.add(LogInterceptor(
      request: true,
      requestHeader: true,
      requestBody: true,
      responseHeader: true,
      responseBody: true,
      error: true,
    ));

  static String get baseUrl => _dio.options.baseUrl;

  static void setToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  static void clearToken() {
    _dio.options.headers.remove('Authorization');
  }

  static Future<Response> get(String path) async => await _dio.get(path);
  static Future<Response> post(String path, dynamic data) async =>
      await _dio.post(path, data: data);
  static Future<Response> put(String path, dynamic data) async =>
      await _dio.put(path, data: data);
  static Future<Response> delete(String path) async => await _dio.delete(path);
}
