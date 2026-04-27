import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/progress_model.dart';
import '../service/progress_service.dart';

class ProgressState {
  final UserProgress? myProgress;
  final bool isLoading;
  final String? error;

  ProgressState({this.myProgress, this.isLoading = false, this.error});

  ProgressState copyWith({UserProgress? myProgress, bool? isLoading, String? error}) {
    return ProgressState(
      myProgress: myProgress ?? this.myProgress,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

class ProgressNotifier extends Notifier<ProgressState> {
  @override
  ProgressState build() {
    return ProgressState();
  }

  Future<void> fetchMyProgress() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final progress = await ref.read(progressServiceProvider).getMyProgress();
      state = state.copyWith(myProgress: progress, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> logActivity(Map<String, dynamic> data) async {
    try {
      await ref.read(progressServiceProvider).logActivity(data);
      await fetchMyProgress();
    } catch (e) {}
  }
}

final progressProvider = NotifierProvider<ProgressNotifier, ProgressState>(ProgressNotifier.new);
