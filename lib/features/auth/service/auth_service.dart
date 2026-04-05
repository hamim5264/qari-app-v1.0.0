import 'package:dio/dio.dart';

class AuthService {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: "https://quran-backend-t6hz.onrender.com",
      headers: {
        "Content-Type": "application/json",
      },
    ),
  );

  /// REGISTER
  Future<Response> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    return await dio.post(
      "/auth/register",
      data: {
        "email": email,
        "password": password,
        "first_name": firstName,
        "last_name": lastName,
      },
    );
  }

  /// LOGIN
  Future<Response> login({
    required String email,
    required String password,
  }) async {
    return await dio.post(
      "/auth/login",
      data: {
        "email": email,
        "password": password,
      },
    );
  }

  /// FORGOT PASSWORD
  Future<Response> forgotPassword(String email) async {
    return await dio.post(
      "/auth/forgot-password",
      data: {
        "email": email,
      },
    );
  }
}