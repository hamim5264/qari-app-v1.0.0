import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/localization/app_localizations.dart';
import '../state/user_state.dart';
import '../../auth/state/auth_state.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/utils/snackbar_utils.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(userProvider.notifier).fetchProfileAndSettings());
  }

  @override
  Widget build(BuildContext context) {
    final userState = ref.watch(userProvider);
    final user = userState.user;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: AppBar(
        title: Text(
          t.t("profile"),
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
      body: userState.isLoading && user == null
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 55,
                    backgroundColor: Colors.grey[900],
                    backgroundImage: user?.profileImageUrl != null
                        ? NetworkImage("${user!.profileImageUrl!}?t=${userState.profileImageTimestamp}")
                        : const AssetImage('assets/images/others/user.png') as ImageProvider,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () async {
                        final picker = ImagePicker();
                        final XFile? image = await picker.pickImage(source: ImageSource.gallery);
                        if (image != null) {
                          await ref.read(userProvider.notifier).uploadProfilePicture(image.path);
                          if (mounted) SnackbarUtils.showSuccess(context, "Profile picture updated");
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.camera_alt, color: Colors.white, size: 18),
                      ),
                    ),
                  ),
                ],
              ),
            ),
                  const SizedBox(height: 24),
                  Text(
                    user?.displayName ?? t.t("name"),
                    style: TextStyle(
                      color: isDark ? Colors.white : Colors.black,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    user?.email ?? "email@example.com",
                    style: const TextStyle(
                      color: AppColors.darkTextSecondary,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 32),
                  _buildProfileInfo(
                    t.t("joined"), 
                    user?.id != null ? "User ID: #${user!.id}" : "Oct 12, 2023", 
                    isDark
                  ),
                  _buildProfileInfo(
                    t.t("subscription_status"), 
                    user?.subscriptionPlan ?? "Free", 
                    isDark,
                    valueColor: AppColors.secondary,
                  ),
                  const SizedBox(height: 32),
                  _buildActionButton("${t.t("premium")} QARI 24/7 Premium", AppColors.primary, Colors.white, () {}),
                  const SizedBox(height: 12),
                  _buildActionButton(t.t("manage"), isDark ? AppColors.darkCard : Colors.white, isDark ? Colors.white : Colors.black, () {}, hasBorder: !isDark),
                  const SizedBox(height: 32),
                  TextButton(
                    onPressed: () {
                      ref.read(authProvider.notifier).logout();
                      Navigator.of(context).popUntil((route) => route.isFirst);
                    },
                    child: Text(
                      t.t("logout"),
                      style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildSettingsList(isDark, t),
                  const SizedBox(height: 40),
                ],
              ),
            ),
    );
  }

  Widget _buildProfileInfo(String label, String value, bool isDark, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
              fontSize: 16,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: valueColor ?? (isDark ? Colors.white : Colors.black),
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(String label, Color bgColor, Color textColor, VoidCallback onTap, {bool hasBorder = false}) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          foregroundColor: textColor,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: hasBorder ? BorderSide(color: Colors.grey[300]!) : BorderSide.none,
          ),
        ),
        child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      ),
    );
  }

  Widget _buildSettingsList(bool isDark, AppLocalizations t) {
    final items = [
      {"icon": Icons.info_outline, "label": t.t("about_qari")},
      {"icon": Icons.star_border, "label": t.t("submit_review")},
      {"icon": Icons.help_outline, "label": t.t("help_center")},
      {"icon": Icons.mail_outline, "label": t.t("ask_application")},
      {"icon": Icons.description_outlined, "label": t.t("terms_of_service")},
      {"icon": Icons.privacy_tip_outlined, "label": t.t("privacy_policy")},
      {"icon": Icons.delete_forever, "label": t.t("delete_account"), "color": Colors.red},
    ];

    return Column(
      children: items.map((item) {
        final color = item["color"] as Color?;
        return ListTile(
          leading: Icon(item["icon"] as IconData, color: color ?? (isDark ? Colors.grey : Colors.grey[600])),
          title: Text(
            item["label"] as String,
            style: TextStyle(color: color ?? (isDark ? Colors.white : Colors.black), fontSize: 15),
          ),
          onTap: () {},
          contentPadding: EdgeInsets.zero,
        );
      }).toList(),
    );
  }
}
