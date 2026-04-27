import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_client.dart';
import '../../auth/models/user_model.dart';
import '../models/user_settings.dart';

final userServiceProvider = Provider<UserService>((ref) {
  return UserService(ref.watch(apiClientProvider));
});

class UserService {
  final Dio _dio;
  UserService(this._dio);

  Future<UserModel> getProfile() async {
    final response = await _dio.get("/user/profile");
    return UserModel.fromJson(response.data);
  }

  Future<UserModel> updateProfile(Map<String, dynamic> data) async {
    final response = await _dio.put("/user/profile", data: data);
    return UserModel.fromJson(response.data);
  }

  Future<UserSettings> getSettings() async {
    final response = await _dio.get("/user/settings");
    return UserSettings.fromJson(response.data);
  }

  Future<UserSettings> updateSettings(UserSettings settings) async {
    final response = await _dio.put("/user/settings", data: settings.toJson());
    return UserSettings.fromJson(response.data);
  }

  Future<void> uploadProfilePicture(String filePath) async {
    String fileName = filePath.split('/').last;
    FormData formData = FormData.fromMap({
      "file": await MultipartFile.fromFile(filePath, filename: fileName),
    });
    await _dio.post("/user/upload-profile-picture", data: formData);
  }

  Future<void> deleteProfilePicture() async {
    await _dio.delete("/user/delete-profile-picture");
  }

  Future<void> submitFeatureRequest(String title, String description) async {
    await _dio.post("/user/feature-request", data: {
      "title": title,
      "description": description,
    });
  }
}
