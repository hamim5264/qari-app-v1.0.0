import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/localization/app_localizations.dart';
import '../models/surah_model.dart';
import '../state/quran_state.dart';
import '../widgets/mushaf_layout_sheet.dart';
import '../state/audio_player_state.dart';
import '../service/quran_service.dart';

class SurahDetailScreen extends ConsumerStatefulWidget {
  final Surah surah;
  const SurahDetailScreen({super.key, required this.surah});

  @override
  ConsumerState<SurahDetailScreen> createState() => _SurahDetailScreenState();
}

class _SurahDetailScreenState extends ConsumerState<SurahDetailScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(quranProvider.notifier).selectSurah(widget.surah.number));
  }

  Future<void> _playSurahFromAyah(int ayahIndex) async {
    final notifier = ref.read(audioPlayerProvider.notifier);
    final audioState = ref.read(audioPlayerProvider);

    if (audioState.currentRecitation?.surahNumber == widget.surah.number) {
      await notifier.playRecitation(audioState.currentRecitation!, startAyahIndex: ayahIndex);
      return;
    }

    try {
      final recitation = await ref.read(quranServiceProvider).getRecitation(
        widget.surah.number, 
        "ar.alafasy" 
      );
      await notifier.playRecitation(recitation, startAyahIndex: ayahIndex);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to load recitation")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final quranState = ref.watch(quranProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: isDark ? Colors.white : Colors.black, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Column(
          children: [
            Text(widget.surah.nameEn, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            Text(widget.surah.nameAr, style: const TextStyle(fontSize: 12, color: AppColors.primary)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.play_circle_outline), 
            onPressed: () => _playSurahFromAyah(0),
          ),
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(
            icon: const Icon(Icons.settings_input_component_outlined), 
            onPressed: () {
              showModalBottomSheet(
                context: context, 
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (_) => const MushafLayoutSheet(),
              );
            }
          ),
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),
      body: quranState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: quranState.selectedSurah?.ayahs.length ?? 0,
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
              itemBuilder: (context, index) {
                final ayah = quranState.selectedSurah!.ayahs[index];
                return _buildAyahItem(ayah, isDark, t, index);
              },
            ),
    );
  }

  Widget _buildAyahItem(Ayah ayah, bool isDark, AppLocalizations t, int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                "${ayah.number}",
                style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
              ),
            ),
            Row(
              children: [
                const Icon(Icons.share_outlined, color: Colors.grey, size: 20),
                const SizedBox(width: 16),
                GestureDetector(
                  onTap: () => _playSurahFromAyah(index),
                  child: const Icon(Icons.play_arrow_outlined, color: Colors.grey, size: 24),
                ),
                const SizedBox(width: 16),
                const Icon(Icons.bookmark_border, color: Colors.grey, size: 20),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          ayah.text,
          textAlign: TextAlign.right,
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.w500,
            height: 1.8,
            fontFamily: 'Cinzel',
          ),
        ),
        const SizedBox(height: 12),
        Text(
          t.t("bismillah_translation"),
          textAlign: TextAlign.left,
          style: const TextStyle(color: AppColors.darkTextSecondary, fontSize: 14),
        ),
        const SizedBox(height: 32),
        Divider(color: isDark ? Colors.white10 : Colors.grey[200]),
        const SizedBox(height: 32),
      ],
    );
  }
}
