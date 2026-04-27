import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/leaderboard_model.dart';
import '../service/leaderboard_service.dart';

class LeaderboardState {
  final LeaderboardData? data;
  final bool isLoading;
  final String? error;

  LeaderboardState({this.data, this.isLoading = false, this.error});

  LeaderboardState copyWith({LeaderboardData? data, bool? isLoading, String? error}) {
    return LeaderboardState(
      data: data ?? this.data,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

class LeaderboardNotifier extends Notifier<LeaderboardState> {
  @override
  LeaderboardState build() {
    return LeaderboardState();
  }

  Future<void> fetchLeaderboard() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final data = await ref.read(leaderboardServiceProvider).getLeaderboard();
      state = state.copyWith(data: data, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

final leaderboardProvider = NotifierProvider<LeaderboardNotifier, LeaderboardState>(LeaderboardNotifier.new);
