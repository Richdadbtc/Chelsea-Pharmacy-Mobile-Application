import '../../data/models/user_model.dart';
import '../../data/services/api_client.dart';
import '../../data/services/api_endpoints.dart';
import '../../core/utils/encryption_service.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepository {
  final ApiClient _apiClient;
  final String _cachedUserKey = 'cached_user';

  AuthRepository(this._apiClient);

  String? _extractAccessToken(dynamic token) {
    if (token is String) return token;
    if (token is Map && token['access_token'] is String) return token['access_token'] as String;
    return null;
  }

  User? _tryParseUser(dynamic decrypted) {
    if (decrypted is! Map) return null;
    if (decrypted.containsKey('_encrypted')) return null;
    if (decrypted['id'] == null) return null;
    return User.fromJson(Map<String, dynamic>.from(decrypted));
  }

  Future<bool> signup({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    String? phone,
    String? dateOfBirth,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.signup,
        data: {
          'firstName': firstName,
          'lastName': lastName,
          'email': email,
          'password': password,
          'phone': phone,
          'dateOfBirth': dateOfBirth,
        },
      );
      final code = response.statusCode ?? 0;
      return code >= 200 && code < 300;
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.login,
        data: {
          'email': email,
          'password': password,
        },
      );
      if (response.statusCode == 200) {
        final accessToken = _extractAccessToken(response.data['token']);
        if (accessToken != null) {
          await _apiClient.saveToken(accessToken);
        }
        final refreshToken = response.data['refreshToken'];
        if (refreshToken != null) {
          await _apiClient.saveRefreshToken(refreshToken);
        }

        final decrypted = EncryptionService.decryptResponsePayload(response.data['data']);
        final user = _tryParseUser(decrypted) ?? await getProfile();
        if (user != null) {
          await cacheUser(user);
        }

        return {
          'token': accessToken,
          'refreshToken': refreshToken,
          'user': user,
        };
      }
      throw Exception('Login failed');
    } catch (e) {
      rethrow;
    }
  }

  Future<User?> getProfile() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.profile);
      if (response.statusCode == 200) {
        final decrypted = EncryptionService.decryptResponsePayload(response.data['data']);
        final user = _tryParseUser(decrypted);
        if (user != null) {
          await cacheUser(user);
          return user;
        }
        return null;
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> logout() async {
    await _apiClient.clearToken();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_cachedUserKey);
  }

  Future<bool> hasToken() async {
    final token = await _apiClient.getToken();
    return token != null && token.isNotEmpty;
  }

  Future<void> cacheUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_cachedUserKey, jsonEncode(user.toJson()));
  }

  Future<User?> getCachedUser() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_cachedUserKey);
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return null;
      return User.fromJson(Map<String, dynamic>.from(decoded));
    } catch (_) {
      return null;
    }
  }

  Future<Map<String, dynamic>> verifyEmail({
    required String email,
    required String otp,
    bool persistTokens = true,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.verifyEmail,
        data: {
          'email': email,
          'otp': otp,
        },
      );
      final code = response.statusCode ?? 0;
      if (code >= 200 && code < 300) {
        final accessToken = _extractAccessToken(response.data['token']);
        if (persistTokens && accessToken != null) {
          await _apiClient.saveToken(accessToken);
        }
        final refreshToken = response.data['refreshToken'];
        if (persistTokens && refreshToken != null) {
          await _apiClient.saveRefreshToken(refreshToken);
        }

        User? user;
        try {
          final decrypted = EncryptionService.decryptResponsePayload(response.data['data']);
          user = _tryParseUser(decrypted);
        } catch (e) {
          print('Error parsing user data in verifyEmail: $e');
        }

        if (user != null) {
          await cacheUser(user);
        }
        return {'token': accessToken, 'refreshToken': refreshToken, 'user': user};
      }
      throw Exception('Verification failed');
    } catch (e) {
      rethrow;
    }
  }

  Future<User?> updateProfile({
    String? firstName,
    String? lastName,
    String? phone,
    String? dateOfBirth,
  }) async {
    try {
      final response = await _apiClient.put(
        ApiEndpoints.profile,
        data: {
          if (firstName != null) 'firstName': firstName,
          if (lastName != null) 'lastName': lastName,
          if (phone != null) 'phone': phone,
          if (dateOfBirth != null) 'dateOfBirth': dateOfBirth,
        },
      );
      final code = response.statusCode ?? 0;
      if (code >= 200 && code < 300) {
        User? user;
        try {
          final decrypted = EncryptionService.decryptResponsePayload(response.data['data']);
          user = _tryParseUser(decrypted);
        } catch (_) {}

        if (user != null) {
          await cacheUser(user);
          return user;
        }

        final cached = await getCachedUser();
        if (cached != null) {
          final merged = User(
            id: cached.id,
            firstName: firstName ?? cached.firstName,
            lastName: lastName ?? cached.lastName,
            email: cached.email,
            phone: phone ?? cached.phone,
            dateOfBirth: dateOfBirth ?? cached.dateOfBirth,
            role: cached.role,
            authProvider: cached.authProvider,
            status: cached.status,
            isVerified: cached.isVerified,
            createdAt: cached.createdAt,
            updatedAt: DateTime.now(),
          );
          await cacheUser(merged);
          return merged;
        }

        final refreshed = await getProfile();
        return refreshed;
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> resendOtp({required String email}) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.resendOtp,
        data: {'email': email},
      );
      return response.statusCode == 200;
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> forgotPassword({required String email}) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.forgotPassword,
        data: {'email': email},
      );
      return response.statusCode == 200;
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> verifyResetOtp({
    required String email,
    required String otp,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.verifyResetOtp,
        data: {
          'email': email,
          'otp': otp,
        },
      );
      return response.statusCode == 200;
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> resetPassword({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.resetPassword,
        data: {
          'email': email,
          'newPassword': password,
        },
      );
      return response.statusCode == 200;
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      final response = await _apiClient.post(
        '/auth/change-password',
        data: {
          'currentPassword': currentPassword,
          'newPassword': newPassword,
        },
      );
      return response.statusCode == 200;
    } catch (e) {
      rethrow;
    }
  }
}
