import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/localization/app_localizations.dart';

class MushafLayoutSheet extends StatefulWidget {
  const MushafLayoutSheet({super.key});

  @override
  State<MushafLayoutSheet> createState() => _MushafLayoutSheetState();
}

class _MushafLayoutSheetState extends State<MushafLayoutSheet> {
  bool showArabic = true;
  bool showTranslation = true;
  double fontSize = 24;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final t = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(t.t("mushaf_layout"), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              IconButton(
                icon: const Icon(Icons.close), 
                onPressed: () => Navigator.of(context).pop()
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildToggleItem(t.t("arabic_text"), showArabic, (val) => setState(() => showArabic = val), isDark),
          const SizedBox(height: 16),
          _buildToggleItem(t.t("translation"), showTranslation, (val) => setState(() => showTranslation = val), isDark),
          const SizedBox(height: 24),
          Text(t.t("font_size"), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          Slider(
            value: fontSize,
            min: 16,
            max: 40,
            activeColor: AppColors.primary,
            onChanged: (val) => setState(() => fontSize = val),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(t.t("apply_settings"), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildToggleItem(String title, bool value, ValueChanged<bool> onChanged, bool isDark) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(fontSize: 16, color: isDark ? Colors.white : Colors.black)),
        Switch(value: value, onChanged: onChanged, activeColor: AppColors.primary),
      ],
    );
  }
}
