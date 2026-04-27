import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/localization/app_localizations.dart';
import '../state/audio_player_state.dart';

class RecitationBottomBar extends ConsumerWidget {
  const RecitationBottomBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final audioState = ref.watch(audioPlayerProvider);
    if (audioState.currentRecitation == null) return const SizedBox.shrink();

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final t = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, -5),
          )
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.primary.withOpacity(0.1),
              child: const Icon(Icons.person, color: AppColors.primary, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    audioState.currentRecitation?.reciter.name ?? "Reciter",
                    style: TextStyle(
                      fontWeight: FontWeight.bold, 
                      fontSize: 13,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    "${t.t("playing_surah")} ${audioState.currentRecitation?.surahNameEnglish}",
                    style: const TextStyle(color: Colors.grey, fontSize: 11),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(Icons.skip_previous, color: isDark ? Colors.white : Colors.black, size: 24), 
              onPressed: () => ref.read(audioPlayerProvider.notifier).skipPrevious(),
            ),
            IconButton(
              icon: Icon(
                audioState.isPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill, 
                size: 36, 
                color: AppColors.primary
              ), 
              onPressed: () => ref.read(audioPlayerProvider.notifier).togglePlay(),
            ),
            IconButton(
              icon: Icon(Icons.skip_next, color: isDark ? Colors.white : Colors.black, size: 24), 
              onPressed: () => ref.read(audioPlayerProvider.notifier).skipNext(),
            ),
          ],
        ),
      ),
    );
  }
}
