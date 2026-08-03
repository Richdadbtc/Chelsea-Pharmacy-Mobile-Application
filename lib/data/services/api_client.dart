import 'package:dio/dio.dart';
import 'package:get/get.dart' as get_x;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';
import 'api_endpoints.dart';

class ApiClient extends get_x.GetxService {
  late Dio _dio;
  final String _tokenKey = 'auth_token';
  final String _refreshTokenKey = 'refresh_token';
  bool _isRefreshing = false;
  Completer<String?>? _refreshCompleter;

  Future<ApiClient> init() async {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 60),
        sendTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final prefs = await SharedPreferences.getInstance();
          final token = prefs.getString(_tokenKey);
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onError: (DioException e, handler) async {
          final status = e.response?.statusCode;
          final req = e.requestOptions;
          final alreadyRetried = req.extra['retried'] == true;
          final isRefreshCall = req.path == ApiEndpoints.refreshToken;

          if (status == 401 && !alreadyRetried && !isRefreshCall) {
            final token = await _refreshAccessToken();
            if (token != null && token.isNotEmpty) {
              req.extra['retried'] = true;
              req.headers['Authorization'] = 'Bearer $token';
              try {
                final response = await _dio.fetch(req);
                return handler.resolve(response);
              } catch (e2) {
                return handler.next(e2 is DioException ? e2 : DioException(requestOptions: req, error: e2));
              }
            } else {
              await clearToken();
            }
          }

          return handler.next(e);
        },
      ),
    );

    return this;
  }

  Future<String?> _refreshAccessToken() async {
    if (_isRefreshing) {
      return _refreshCompleter?.future ?? Future.value(null);
    }

    _isRefreshing = true;
    _refreshCompleter = Completer<String?>();

    try {
      final prefs = await SharedPreferences.getInstance();
      final refreshToken = prefs.getString(_refreshTokenKey);
      if (refreshToken == null || refreshToken.isEmpty) {
        _refreshCompleter?.complete(null);
        return null;
      }

      final refreshDio = Dio(
        BaseOptions(
          baseUrl: ApiEndpoints.baseUrl,
          connectTimeout: const Duration(seconds: 60),
          sendTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );

      final response = await refreshDio.post(
        ApiEndpoints.refreshToken,
        data: {'refreshToken': refreshToken},
      );

      final code = response.statusCode ?? 0;
      if (code >= 200 && code < 300) {
        final token = _extractAccessToken(response.data['token'] ?? response.data['accessToken'] ?? response.data);
        final newRefresh = response.data is Map ? response.data['refreshToken'] : null;
        if (token != null && token.isNotEmpty) {
          await saveToken(token);
        }
        if (newRefresh is String && newRefresh.isNotEmpty) {
          await saveRefreshToken(newRefresh);
        }
        _refreshCompleter?.complete(token);
        return token;
      }

      _refreshCompleter?.complete(null);
      return null;
    } catch (_) {
      _refreshCompleter?.complete(null);
      return null;
    } finally {
      _isRefreshing = false;
    }
  }

  String? _extractAccessToken(dynamic token) {
    if (token is String) return token;
    if (token is Map && token['access_token'] is String) return token['access_token'] as String;
    return null;
  }

  // GET request
  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) async {
    try {
      return await _dio.get(path, queryParameters: queryParameters);
    } catch (e) {
      rethrow;
    }
  }

  // POST request
  Future<Response> post(String path, {dynamic data}) async {
    try {
      return await _dio.post(path, data: data);
    } catch (e) {
      rethrow;
    }
  }

  // PUT request
  Future<Response> put(String path, {dynamic data}) async {
    try {
      return await _dio.put(path, data: data);
    } catch (e) {
      rethrow;
    }
  }

  // DELETE request
  Future<Response> delete(String path) async {
    try {
      return await _dio.delete(path);
    } catch (e) {
      rethrow;
    }
  }

  // Token management
  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  Future<void> saveRefreshToken(String refreshToken) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_refreshTokenKey, refreshToken);
  }

  Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    await prefs.remove(_refreshTokenKey);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  Future<String?> getRefreshToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_refreshTokenKey);
  }
}
