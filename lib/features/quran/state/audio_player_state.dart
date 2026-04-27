import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import '../models/recitation_model.dart';
import '../models/surah_model.dart';

class AudioPlayerState {
  final bool isPlaying;
  final bool isLoading;
  final Recitation? currentRecitation;
  final int? currentAyahIndex;
  final Duration position;
  final Duration duration;

  AudioPlayerState({
    this.isPlaying = false,
    this.isLoading = false,
    this.currentRecitation,
    this.currentAyahIndex,
    this.position = Duration.zero,
    this.duration = Duration.zero,
  });

  AudioPlayerState copyWith({
    bool? isPlaying,
    bool? isLoading,
    Recitation? currentRecitation,
    int? currentAyahIndex,
    Duration? position,
    Duration? duration,
  }) {
    return AudioPlayerState(
      isPlaying: isPlaying ?? this.isPlaying,
      isLoading: isLoading ?? this.isLoading,
      currentRecitation: currentRecitation ?? this.currentRecitation,
      currentAyahIndex: currentAyahIndex ?? this.currentAyahIndex,
      position: position ?? this.position,
      duration: duration ?? this.duration,
    );
  }
}

class AudioPlayerNotifier extends Notifier<AudioPlayerState> {
  late AudioPlayer _player;

  @override
  AudioPlayerState build() {
    _player = AudioPlayer();
    
    _player.playerStateStream.listen((playerState) {
      state = state.copyWith(
        isPlaying: playerState.playing,
        isLoading: playerState.processingState == ProcessingState.loading || 
                   playerState.processingState == ProcessingState.buffering,
      );
    });

    _player.positionStream.listen((pos) {
      state = state.copyWith(position: pos);
    });

    _player.durationStream.listen((dur) {
      state = state.copyWith(duration: dur ?? Duration.zero);
    });

    _player.currentIndexStream.listen((index) {
      state = state.copyWith(currentAyahIndex: index);
    });

    ref.onDispose(() {
      _player.dispose();
    });

    return AudioPlayerState();
  }

  Future<void> playRecitation(Recitation recitation, {int startAyahIndex = 0}) async {
    try {
      state = state.copyWith(isLoading: true, currentRecitation: recitation);
      
      final playlist = ConcatenatingAudioSource(
        children: recitation.audioFiles.map((ayah) {
          return AudioSource.uri(Uri.parse(ayah.audioUrl));
        }).toList(),
      );

      await _player.setAudioSource(playlist, initialIndex: startAyahIndex);
      await _player.play();
      
      state = state.copyWith(isLoading: false, isPlaying: true, currentAyahIndex: startAyahIndex);
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> togglePlay() async {
    if (_player.playing) {
      await _player.pause();
    } else {
      await _player.play();
    }
  }

  Future<void> skipNext() async {
    if (_player.hasNext) {
      await _player.seekToNext();
    }
  }

  Future<void> skipPrevious() async {
    if (_player.hasPrevious) {
      await _player.seekToPrevious();
    }
  }

  Future<void> stop() async {
    await _player.stop();
    state = state.copyWith(isPlaying: false, currentRecitation: null, currentAyahIndex: null);
  }
}

final audioPlayerProvider = NotifierProvider<AudioPlayerNotifier, AudioPlayerState>(AudioPlayerNotifier.new);
