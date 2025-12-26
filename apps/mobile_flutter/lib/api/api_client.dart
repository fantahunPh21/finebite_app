import 'package:dio/dio.dart';

class ApiClient {
  ApiClient._internal()
      : _dio = Dio(
          BaseOptions(
            baseUrl: 'http://localhost:8080',
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 20),
          ),
        );

  static final ApiClient instance = ApiClient._internal();

  final Dio _dio;
  String? _token;

  void setToken(String? token) {
    _token = token;
  }

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) {
    return _dio.get<T>(
      path,
      queryParameters: queryParameters,
      options: Options(headers: _jsonHeaders()),
    );
  }

  Future<Response<T>> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    bool isMultipart = false,
  }) {
    return _dio.post<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: Options(
        headers: isMultipart ? _multipartHeaders() : _jsonHeaders(),
      ),
    );
  }

  Map<String, String> _jsonHeaders() {
    return {
      'Content-Type': 'application/json',
      ..._authHeader(),
    };
  }

  Map<String, String> _multipartHeaders() {
    // Let Dio set the correct multipart boundary; we only add Authorization.
    return _authHeader();
  }

  Map<String, String> _authHeader() {
    if (_token == null) return const {};
    return {'Authorization': 'Bearer $_token'};
  }
}


