import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/localization/locale_provider.dart';
import '../../../core/localization/app_localizations.dart';
import '../state/user_state.dart';

class LanguageSettingsScreen extends ConsumerWidget {
  const LanguageSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLocale = ref.watch(localeProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final t = AppLocalizations.of(context)!;

    final popularLanguages = [
      {"code": "en", "name": "English", "native": "English"},
      {"code": "ar", "name": "Arabic", "native": "العربية"},
      {"code": "ur", "name": "Urdu", "native": "اردو"},
      {"code": "tr", "name": "Turkish", "native": "Türkçe"},
    ];

    final otherLanguages = [
      {"code": "fr", "name": "French", "native": "Français"},
      {"code": "de", "name": "German", "native": "Deutsch"},
      {"code": "es", "name": "Spanish", "native": "Español"},
      {"code": "ru", "name": "Russian", "native": "Русский"},
      {"code": "it", "name": "Italian", "native": "Italiano"},
      {"code": "pt", "name": "Portuguese", "native": "Português"},
      {"code": "zh", "name": "Chinese", "native": "中文"},
    ];

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: AppBar(
        title: Text(
          t.t("languages"),
          style: TextStyle(
            color: isDark ? Colors.white : AppColors.lightTextPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: isDark ? Colors.white : Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _buildInfoBox(isDark, t),
          const SizedBox(height: 24),
          _buildSectionTitle(t.t("popular_languages"), isDark),
          ...popularLanguages.map((l) => _LanguageTile(
                name: l["name"]!,
                native: l["native"]!,
                isActive: currentLocale.languageCode == l["code"],
                isDark: isDark,
                onTap: () {
                  ref.read(localeProvider.notifier).state = Locale(l["code"]!);
                  ref.read(userProvider.notifier).updateLanguage(l["code"]!);
                },
              )),
          const SizedBox(height: 24),
          _buildSectionTitle(t.t("other_languages"), isDark),
          ...otherLanguages.map((l) => _LanguageTile(
                name: l["name"]!,
                native: l["native"]!,
                isActive: currentLocale.languageCode == l["code"],
                isDark: isDark,
                onTap: () {
                  ref.read(localeProvider.notifier).state = Locale(l["code"]!);
                  ref.read(userProvider.notifier).updateLanguage(l["code"]!);
                },
              )),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildInfoBox(bool isDark, AppLocalizations t) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: isDark ? null : Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          const Icon(Icons.lightbulb_outline, color: AppColors.secondary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              t.t("language_info"),
              style: const TextStyle(color: AppColors.darkTextSecondary, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          color: isDark ? Colors.white : Colors.black,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _LanguageTile extends StatelessWidget {
  final String name;
  final String native;
  final bool isActive;
  final bool isDark;
  final VoidCallback onTap;

  const _LanguageTile({
    required this.name,
    required this.native,
    required this.isActive,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: isDark ? (isActive ? Border.all(color: AppColors.primary) : null) : Border.all(color: isActive ? AppColors.primary : Colors.grey[200]!),
      ),
      child: ListTile(
        title: Text(
          name,
          style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(native, style: const TextStyle(color: AppColors.darkTextSecondary, fontSize: 12)),
        trailing: isActive ? const Icon(Icons.check_circle, color: AppColors.secondary) : null,
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
