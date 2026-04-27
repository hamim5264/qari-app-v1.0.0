import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/localization/app_localizations.dart';
import '../state/quran_state.dart';
import '../state/voice_evaluation_state.dart';
import '../models/surah_model.dart';
import 'surah_list_screen.dart';

class RecitationScreen extends ConsumerStatefulWidget {
  final Surah surah;
  const RecitationScreen({super.key, required this.surah});

  @override
  ConsumerState<RecitationScreen> createState() => _RecitationScreenState();
}

class _RecitationScreenState extends ConsumerState<RecitationScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(quranProvider.notifier).selectSurah(widget.surah.number));
  }

  @override
  Widget build(BuildContext context) {
    final quranState = ref.watch(quranProvider);
    final voiceState = ref.watch(voiceEvaluationProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: isDark ? Colors.white : Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          children: [
            Text(
              widget.surah.nameEn,
              style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text(
              "Ayah 1 - \${widget.surah.ayahCount}",
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: isDark ? Colors.white : Colors.black),
            onPressed: () {
               // Show search logic
            },
          ),
          IconButton(
            icon: Icon(Icons.settings_outlined, color: isDark ? Colors.white : Colors.black),
            onPressed: () {
               // Show settings
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildProgressHeader(quranState.selectedSurah, isDark),
          Expanded(
            child: quranState.isLoading
                ? const Center(child: CircularProgressIndicator())
                : _buildAyahListView(quranState.selectedSurah, voiceState.result, isDark),
          ),
          _buildControlPanel(voiceState, t, isDark),
        ],
      ),
    );
  }

  Widget _buildProgressHeader(SurahDetail? surah, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: isDark ? null : Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Recitation Accuracy",
                style: TextStyle(color: isDark ? Colors.white70 : Colors.grey[600], fontSize: 12, fontWeight: FontWeight.w600),
              ),
              const Text(
                "0%",
                style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: 0,
            backgroundColor: AppColors.primary.withOpacity(0.1),
            color: AppColors.primary,
            minHeight: 6,
            borderRadius: BorderRadius.circular(10),
          ),
        ],
      ),
    );
  }

  Widget _buildAyahListView(SurahDetail? surah, Map<String, dynamic>? evaluationResult, bool isDark) {
    if (surah == null) return const SizedBox.shrink();
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      itemCount: surah.ayahs.length,
      itemBuilder: (context, index) {
        final ayah = surah.ayahs[index];
        
        // Mocking evaluation color based on result structure provided in prompt
        // Green: Correct, Yellow: Small mistake, Red: Wrong
        Color ayahColor = isDark ? Colors.white : Colors.black;
        
        return Container(
          margin: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      "\${ayah.number}",
                      style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12),
                    ),
                  ),
                  const Spacer(),
                  const Icon(Icons.more_horiz, color: Colors.grey),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                ayah.text,
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: ayahColor,
                  fontSize: 26,
                  height: 2,
                  fontFamily: 'Cinzel',
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                "In the name of Allah, the Entirely Merciful, the Especially Merciful.",
                textAlign: TextAlign.left,
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildControlPanel(VoiceEvaluationState state, AppLocalizations t, bool isDark) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 40),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, -5))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildIconButton(Icons.music_note_outlined, isDark),
          _buildIconButton(Icons.bookmark_border, isDark),
          _buildMicButton(state),
          _buildIconButton(Icons.pause_circle_outline, isDark),
          _buildIconButton(Icons.menu_book_outlined, isDark),
        ],
      ),
    );
  }

  Widget _buildIconButton(IconData icon, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[100],
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: isDark ? Colors.white70 : Colors.black87, size: 24),
    );
  }

  Widget _buildMicButton(VoiceEvaluationState state) {
    return GestureDetector(
      onTap: () {
        final notifier = ref.read(voiceEvaluationProvider.notifier);
        if (state.isRecording) {
          notifier.stopAndEvaluate(
            surahNumber: widget.surah.number,
            ayahStart: 1, 
            ayahEnd: 10,
          );
        } else {
          notifier.startRecording();
        }
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: state.isRecording ? Colors.red : AppColors.primary,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: (state.isRecording ? Colors.red : AppColors.primary).withOpacity(0.3),
              blurRadius: 15,
              spreadRadius: 2,
            )
          ],
        ),
        child: state.isProcessing 
          ? const SizedBox(width: 32, height: 32, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3))
          : Icon(
              state.isRecording ? Icons.stop_rounded : Icons.mic_rounded,
              color: Colors.white,
              size: 32,
            ),
      ),
    );
  }
}
