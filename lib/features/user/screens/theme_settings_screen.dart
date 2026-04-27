import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/localization/app_localizations.dart';
import '../state/user_state.dart';

class ThemeSettingsScreen extends ConsumerWidget {
  const ThemeSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: AppBar(
        title: Text(
          t.t("theme"),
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
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoBox(isDark, t),
            const SizedBox(height: 32),
            Text(
              t.t("theme_mode"),
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _ThemeOption(
              icon: Icons.wb_sunny_outlined,
              title: t.t("light"),
              subtitle: t.t("light_desc"),
              isActive: themeMode == ThemeMode.light,
              isDark: isDark,
              onTap: () {
                ref.read(themeProvider.notifier).setTheme(ThemeMode.light);
                ref.read(userProvider.notifier).updateTheme('Light');
              },
            ),
            const SizedBox(height: 12),
            _ThemeOption(
              icon: Icons.nightlight_round,
              title: t.t("dark"),
              subtitle: t.t("dark_desc"),
              isActive: themeMode == ThemeMode.dark,
              isDark: isDark,
              onTap: () {
                ref.read(themeProvider.notifier).setTheme(ThemeMode.dark);
                ref.read(userProvider.notifier).updateTheme('Dark');
              },
            ),
            const SizedBox(height: 12),
            _ThemeOption(
              icon: Icons.phone_android,
              title: t.t("default"),
              subtitle: t.t("default_desc"),
              isActive: themeMode == ThemeMode.system,
              isDark: isDark,
              onTap: () {
                ref.read(themeProvider.notifier).setTheme(ThemeMode.system);
                ref.read(userProvider.notifier).updateTheme('Default');
              },
            ),
          ],
        ),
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
          const Icon(Icons.palette_outlined, color: AppColors.secondary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              t.t("theme_info"),
              style: const TextStyle(color: AppColors.darkTextSecondary, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

class _ThemeOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isActive;
  final bool isDark;
  final VoidCallback onTap;

  const _ThemeOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isActive,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isActive ? AppColors.primary : (isDark ? Colors.transparent : Colors.grey[200]!),
            width: 1.5,
          ),
          boxShadow: isActive ? [BoxShadow(color: AppColors.primary.withOpacity(0.1), blurRadius: 10)] : null,
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: (isActive ? AppColors.primary : Colors.grey).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: isActive ? AppColors.primary : Colors.grey),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: isDark ? Colors.white : Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(color: AppColors.darkTextSecondary, fontSize: 13),
                  ),
                ],
              ),
            ),
            if (isActive)
              const Icon(Icons.check_circle, color: AppColors.secondary),
          ],
        ),
      ),
    );
  }
}
