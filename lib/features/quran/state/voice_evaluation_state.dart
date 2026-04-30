import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';
import '../service/voice_service.dart';

import '../../progress/service/progress_service.dart';

class VoiceEvaluationState {
  final bool isRecording;
  final bool isProcessing;
  final Map<String, dynamic>? result;
  final String? error;

  VoiceEvaluationState({
    this.isRecording = false,
    this.isProcessing = false,
    this.result,
    this.error,
  });

  VoiceEvaluationState copyWith({
    bool? isRecording,
    bool? isProcessing,
    Map<String, dynamic>? result,
    String? error,
  }) {
    return VoiceEvaluationState(
      isRecording: isRecording ?? this.isRecording,
      isProcessing: isProcessing ?? this.isProcessing,
      result: result ?? this.result,
      error: error ?? this.error,
    );
  }
}

class VoiceEvaluationNotifier extends Notifier<VoiceEvaluationState> {
  final _record = AudioRecorder();
  String? _lastPath;
  DateTime? _startTime;

  @override
  VoiceEvaluationState build() {
    ref.onDispose(() {
      _record.dispose();
    });
    return VoiceEvaluationState();
  }

  Future<void> startRecording() async {
    try {
      if (await _record.hasPermission()) {
        final directory = await getTemporaryDirectory();
        final path = '${directory.path}/recitation_\${DateTime.now().millisecondsSinceEpoch}.m4a';
        _lastPath = path;

        final config = RecordConfig();
        await _record.start(config, path: path);
        _startTime = DateTime.now();
        
        try {
          await ref.read(progressServiceProvider).startSession();
        } catch (e) {
          // Ignore analytics failures
        }

        state = state.copyWith(isRecording: true, error: null);
      }
    } catch (e) {
      state = state.copyWith(error: "Failed to start recording: \$e");
    }
  }

  Future<void> stopAndEvaluate({
    required int surahNumber,
    required int ayahStart,
    required int ayahEnd,
  }) async {
    try {
      final path = await _record.stop();
      state = state.copyWith(isRecording: false, isProcessing: true);

      if (_startTime != null) {
        final duration = DateTime.now().difference(_startTime!).inSeconds;
        try {
          await ref.read(progressServiceProvider).endSession({'duration_seconds': duration});
          await ref.read(progressServiceProvider).logActivity({
            'activity_type': 'recitation',
            'surah_number': surahNumber,
            'ayah_number': ayahStart,
            'duration_seconds': duration,
            'accuracy_score': 0.0 // To be updated when evaluation completes
          });
        } catch (e) {
          // Ignore analytics failures
        }
        _startTime = null;
      }

      if (path != null) {
        final result = await ref.read(voiceServiceProvider).evaluateRecitation(
          surahNumber: surahNumber,
          ayahStart: ayahStart,
          ayahEnd: ayahEnd,
          filePath: path,
        );
        state = state.copyWith(isProcessing: false, result: result);
      }
    } catch (e) {
      state = state.copyWith(isProcessing: false, error: "Evaluation failed: \$e");
    }
  }

  void reset() {
    state = VoiceEvaluationState();
  }
}

final voiceEvaluationProvider = NotifierProvider<VoiceEvaluationNotifier, VoiceEvaluationState>(VoiceEvaluationNotifier.new);
