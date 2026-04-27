import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/surah_model.dart';
import '../models/recitation_model.dart';
import '../service/quran_service.dart';

class QuranState {
  final List<Surah> surahs;
  final List<Reciter> reciters;
  final SurahDetail? selectedSurah;
  final Recitation? currentRecitation;
  final bool isLoading;
  final String? error;

  QuranState({
    this.surahs = const [],
    this.reciters = const [],
    this.selectedSurah,
    this.currentRecitation,
    this.isLoading = false,
    this.error,
  });

  QuranState copyWith({
    List<Surah>? surahs,
    List<Reciter>? reciters,
    SurahDetail? selectedSurah,
    Recitation? currentRecitation,
    bool? isLoading,
    String? error,
  }) {
    return QuranState(
      surahs: surahs ?? this.surahs,
      reciters: reciters ?? this.reciters,
      selectedSurah: selectedSurah ?? this.selectedSurah,
      currentRecitation: currentRecitation ?? this.currentRecitation,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

class QuranNotifier extends Notifier<QuranState> {
  @override
  QuranState build() {
    return QuranState();
  }

  Future<void> fetchSurahs() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final surahs = await ref.read(quranServiceProvider).getSurahs();
      state = state.copyWith(surahs: surahs, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchReciters() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final reciters = await ref.read(quranServiceProvider).getReciters();
      state = state.copyWith(reciters: reciters, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> selectSurah(int number) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final surahDetail = await ref.read(quranServiceProvider).getSurah(number);
      state = state.copyWith(selectedSurah: surahDetail, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

final quranProvider = NotifierProvider<QuranNotifier, QuranState>(QuranNotifier.new);
