import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/localization/app_localizations.dart';
import '../state/user_state.dart';
import 'profile_screen.dart';
import 'language_settings_screen.dart';
import 'theme_settings_screen.dart';
import 'subscription_screen.dart';
import 'add_feature_screen.dart';
import '../../auth/state/auth_state.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userState = ref.watch(userProvider);
    final user = userState.user;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: AppBar(
        title: Text(
          t.t("settings"),
          style: TextStyle(
            color: isDark ? Colors.white : AppColors.lightTextPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: isDark ? Colors.white : Colors.black, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _buildProfileCard(context, user, isDark, t),
          const SizedBox(height: 24),
          _buildSectionHeader(t.t("display"), isDark),
          _SettingsTile(
            icon: Icons.grid_view,
            title: t.t("layout_options"),
            onTap: () {},
            isDark: isDark,
          ),
          _SettingsTile(
            icon: Icons.visibility_off_outlined,
            title: t.t("show_hide_elements"),
            onTap: () {},
            isDark: isDark,
          ),
          _SettingsTile(
            icon: Icons.highlight_outlined,
            title: t.t("highlights"),
            onTap: () {},
            isDark: isDark,
          ),
          const SizedBox(height: 16),
          _buildSectionHeader(t.t("appearance"), isDark),
          _SettingsTile(
            icon: Icons.language,
            title: t.t("languages"),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const LanguageSettingsScreen()));
            },
            isDark: isDark,
          ),
          _SettingsTile(
            icon: Icons.palette_outlined,
            title: t.t("theme"),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ThemeSettingsScreen()));
            },
            isDark: isDark,
          ),
          const SizedBox(height: 16),
          _buildSectionHeader(t.t("sounds_tactile"), isDark),
          _SettingsTile(
            icon: Icons.volume_up_outlined,
            title: t.t("sound_settings"),
            onTap: () {},
            isDark: isDark,
          ),
          _SettingsSwitchTile(
            icon: Icons.vibration,
            title: t.t("tactile_feedback"),
            value: true,
            onChanged: (val) {},
            isDark: isDark,
          ),
          const SizedBox(height: 16),
          _buildSectionHeader(t.t("downloads"), isDark),
          _SettingsTile(
            icon: Icons.file_download_outlined,
            title: t.t("manage_downloads"),
            onTap: () {},
            isDark: isDark,
          ),
          const SizedBox(height: 16),
          _buildSectionHeader(t.t("subscription"), isDark),
          _SettingsTile(
            icon: Icons.star_border,
            title: t.t("subscription_status"),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const SubscriptionScreen()));
            },
            isDark: isDark,
          ),
          _SettingsTile(
            icon: Icons.workspace_premium_outlined,
            title: t.t("manage_plan"),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const SubscriptionScreen()));
            },
            isDark: isDark,
          ),
          const SizedBox(height: 16),
          _buildSectionHeader(t.t("more"), isDark),
          _SettingsTile(
            icon: Icons.add_circle_outline,
            title: t.t("add_features"),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const AddFeatureScreen()));
            },
            isDark: isDark,
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context, user, bool isDark, AppLocalizations t) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen()));
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF0D3D33), // Updated to match Home Green theme
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 32,
              backgroundColor: Colors.white12,
              backgroundImage: user?.profileImageUrl != null
                  ? NetworkImage(user!.profileImageUrl!)
                  : const AssetImage('assets/images/others/user.png') as ImageProvider,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user?.displayName ?? t.t("name"),
                    style: const TextStyle(
                      color: Colors.white, 
                      fontWeight: FontWeight.bold, 
                      fontSize: 18,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    user?.email ?? "",
                    style: const TextStyle(
                      color: Colors.white54, 
                      fontSize: 13,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          t.t("premium"),
                          style: const TextStyle(
                            color: AppColors.secondary, 
                            fontSize: 14, 
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 4,
                        height: 4,
                        decoration: const BoxDecoration(color: Colors.white54, shape: BoxShape.circle),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          t.t("manage"),
                          style: const TextStyle(
                            color: Colors.white, 
                            fontSize: 14,
                            decoration: TextDecoration.underline,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white10,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.workspace_premium, color: AppColors.secondary, size: 24),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 8),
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

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isDark;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: isDark ? null : Border.all(color: Colors.grey[200]!),
      ),
      child: ListTile(
        leading: Icon(icon, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary),
        title: Text(
          title,
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontSize: 15,
          ),
        ),
        trailing: Icon(Icons.chevron_right, color: isDark ? Colors.grey : Colors.grey[400]),
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

class _SettingsSwitchTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool isDark;

  const _SettingsSwitchTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.onChanged,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: isDark ? null : Border.all(color: Colors.grey[200]!),
      ),
      child: ListTile(
        leading: Icon(icon, color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary),
        title: Text(
          title,
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontSize: 15,
          ),
        ),
        trailing: Switch(
          value: value,
          onChanged: onChanged,
          activeColor: AppColors.primary,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
