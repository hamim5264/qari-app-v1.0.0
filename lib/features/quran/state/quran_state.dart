import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/surah_model.dart';
import '../models/recitation_model.dart';
import '../service/quran_service.dart';

enum ReadingLayoutType {
  book,
  quranText,
  translation,
}

class QuranState {
  final List<Surah> surahs;
  final List<Reciter> reciters;
  final SurahDetail? selectedSurah;
  final Recitation? currentRecitation;
  final bool isLoading;
  final String? error;
  final bool showTranslation;
  final bool showVerses;
  final ReadingLayoutType readingLayout;
  final double fontSize;

  QuranState({
    this.surahs = const [],
    this.reciters = const [],
    this.selectedSurah,
    this.currentRecitation,
    this.isLoading = false,
    this.error,
    this.showTranslation = true,
    this.showVerses = true,
    this.readingLayout = ReadingLayoutType.quranText,
    this.fontSize = 26.0,
  });

  QuranState copyWith({
    List<Surah>? surahs,
    List<Reciter>? reciters,
    SurahDetail? selectedSurah,
    Recitation? currentRecitation,
    bool? isLoading,
    String? error,
    bool? showTranslation,
    bool? showVerses,
    ReadingLayoutType? readingLayout,
    double? fontSize,
  }) {
    return QuranState(
      surahs: surahs ?? this.surahs,
      reciters: reciters ?? this.reciters,
      selectedSurah: selectedSurah ?? this.selectedSurah,
      currentRecitation: currentRecitation ?? this.currentRecitation,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      showTranslation: showTranslation ?? this.showTranslation,
      showVerses: showVerses ?? this.showVerses,
      readingLayout: readingLayout ?? this.readingLayout,
      fontSize: fontSize ?? this.fontSize,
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

  void toggleTranslation() {
    state = state.copyWith(showTranslation: !state.showTranslation);
  }

  void toggleVerses() {
    state = state.copyWith(showVerses: !state.showVerses);
  }

  void updateReadingLayout(ReadingLayoutType layout) {
    state = state.copyWith(readingLayout: layout);
  }

  void updateFontSize(double size) {
    state = state.copyWith(fontSize: size);
  }
}

final quranProvider = NotifierProvider<QuranNotifier, QuranState>(QuranNotifier.new);
