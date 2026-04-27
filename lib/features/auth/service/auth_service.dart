import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_client.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(ref.watch(apiClientProvider));
});

class AuthService {
  final Dio _dio;
  AuthService(this._dio);

  Future<Response> register({
    required String email,
    required String password,
    String? firstName,
    required String lastName,
  }) async {
    try {
      return await _dio.post(
        "/auth/register",
        data: {
          "email": email,
          "password": password,
          "first_name": firstName,
          "last_name": lastName,
        },
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> login({
    required String email,
    required String password,
  }) async {
    try {
      return await _dio.post(
        "/auth/login",
        data: {
          "email": email,
          "password": password,
        },
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> verifyEmail(String token) async {
    try {
      return await _dio.post("/auth/verify-email", queryParameters: {"token": token});
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> resendVerification(String email) async {
    try {
      return await _dio.post("/auth/resend-verification", queryParameters: {"email": email});
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> forgotPassword(String email) async {
    try {
      return await _dio.post(
        "/auth/forgot-password",
        data: {"email": email},
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    try {
      return await _dio.post(
        "/auth/reset-password",
        data: {
          "token": token,
          "new_password": newPassword,
        },
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> googleLogin(Map<String, dynamic> data) async {
    try {
      return await _dio.post("/auth/google", data: data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> appleLogin(Map<String, dynamic> data) async {
    try {
      return await _dio.post("/auth/apple", data: data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Response> updateDeviceToken({
    required String token,
    required String deviceType,
  }) async {
    try {
      return await _dio.post(
        "/notifications/device-token",
        data: {
          "token": token,
          "device_type": deviceType,
        },
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(DioException e) {
    if (e.response != null && e.response?.data != null) {
      final data = e.response?.data;
      if (data is Map && data.containsKey('detail')) {
        return data['detail'].toString();
      }
    }
    return e.message ?? "An unexpected error occurred";
  }
}
