import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_client.dart';
import '../models/progress_model.dart';

final progressServiceProvider = Provider<ProgressService>((ref) {
  return ProgressService(ref.watch(apiClientProvider));
});

class ProgressService {
  final Dio _dio;
  ProgressService(this._dio);

  Future<UserProgress> getMyProgress() async {
    final response = await _dio.get("/progress/my-progress");
    return UserProgress.fromJson(response.data);
  }

  Future<void> logActivity(Map<String, dynamic> data) async {
    await _dio.post("/progress/log-activity", data: data);
  }

  Future<void> completeSurah(int surahNumber) async {
    await _dio.post("/progress/complete-surah/$surahNumber");
  }

  Future<Map<String, dynamic>> startSession() async {
    final response = await _dio.post("/progress/start-session");
    return response.data;
  }

  Future<void> endSession(Map<String, dynamic> data) async {
    await _dio.post("/progress/end-session", data: data);
  }
}
