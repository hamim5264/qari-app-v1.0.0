import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../models/surah_model.dart';

class AyahListItem extends StatelessWidget {
  final Ayah ayah;
  final bool showTranslation;
  final bool showVerses;
  final bool isDark;
  final Map<String, dynamic>? evaluationResult;

  final double fontSize;

  const AyahListItem({
    super.key,
    required this.ayah,
    required this.showTranslation,
    required this.showVerses,
    required this.isDark,
    required this.fontSize,
    this.evaluationResult,
  });

  @override
  Widget build(BuildContext context) {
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
                  "${ayah.number}",
                  style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 12),
                ),
              ),
              const Spacer(),
              const Icon(Icons.more_horiz, color: Colors.grey),
            ],
          ),
          const SizedBox(height: 16),
          if (showVerses) _buildAyahText(),
          if (showTranslation) ...[
            const SizedBox(height: 12),
            const Text(
              "In the name of Allah, the Entirely Merciful, the Especially Merciful.",
              textAlign: TextAlign.left,
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAyahText() {
    final words = ayah.text.split(' ');

    return Wrap(
      alignment: WrapAlignment.end,
      textDirection: TextDirection.rtl,
      spacing: 8.0,
      runSpacing: 8.0,
      children: words.map((word) {
        Color wordColor = isDark ? Colors.white : Colors.black;

        // Mocking the color based on index for testing since API format is unknown
        // In reality, this would use evaluationResult
        if (evaluationResult != null && evaluationResult!.isNotEmpty) {
           // We will map this when we know the exact response
           // For now, if evaluating, we just use default colors or mock it
        }

        return Text(
          word,
          textAlign: TextAlign.right,
          style: TextStyle(
            color: wordColor,
            fontSize: fontSize,
            height: 2,
            fontFamily: 'Cinzel',
          ),
        );
      }).toList(),
    );
  }
}
