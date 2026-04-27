import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_client.dart';
import '../models/leaderboard_model.dart';

final leaderboardServiceProvider = Provider<LeaderboardService>((ref) {
  return LeaderboardService(ref.watch(apiClientProvider));
});

class LeaderboardService {
  final Dio _dio;
  LeaderboardService(this._dio);

  Future<LeaderboardData> getLeaderboard({int limit = 100}) async {
    final response = await _dio.get("/leaderboard/leaderboard", queryParameters: {"limit": limit});
    return LeaderboardData.fromJson(response.data);
  }
}
