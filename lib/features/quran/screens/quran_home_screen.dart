import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/localization/app_localizations.dart';
import '../../user/state/user_state.dart';
import '../../notifications/state/notification_state.dart';
import '../../notifications/screens/notifications_screen.dart';
import '../../progress/state/progress_state.dart';
import '../../leaderboard/screens/leaderboard_screen.dart';
import '../../community/screens/community_screen.dart';
import 'recitation_screen.dart';
import '../models/surah_model.dart';

class QuranHomeScreen extends ConsumerStatefulWidget {
  const QuranHomeScreen({super.key});

  @override
  ConsumerState<QuranHomeScreen> createState() => _QuranHomeScreenState();
}

class _QuranHomeScreenState extends ConsumerState<QuranHomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(progressProvider.notifier).fetchMyProgress();
      ref.read(userProvider.notifier).fetchProfileAndSettings();
    });
  }

  @override
  Widget build(BuildContext context) {
    final userState = ref.watch(userProvider);
    final user = userState.user;
    final notificationState = ref.watch(notificationProvider);
    final progressState = ref.watch(progressProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await ref.read(progressProvider.notifier).fetchMyProgress();
            await ref.read(userProvider.notifier).fetchProfileAndSettings();
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                _buildHeader(context, user, notificationState.unreadCount, isDark, t),
                const SizedBox(height: 30),
                _buildRecitationCard(context, isDark, t),
                const SizedBox(height: 24),
                _buildStatsRow(isDark, t, progressState.myProgress),
                const SizedBox(height: 24),
                _buildCommunityCard(isDark, t),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      t.t("continue_learning"),
                      style: TextStyle(
                        color: isDark ? Colors.white : Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // This logic should be handled by the main screen controller to switch tabs
                      },
                      child: Text(
                        t.t("view_library"),
                        style: const TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildContinueLearningItem(
                  typeKey: "recent_surah",
                  title: "Surah Al-Mulk",
                  currentAyah: 22,
                  totalAyahs: 30,
                  imagePath: "assets/images/others/background.jpg",
                  isDark: isDark,
                  buttonTextKey: "resume",
                  t: t,
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => RecitationScreen(
                        surah: Surah(id: 67, number: 67, nameAr: "سُورَةُ المُلۡكِ", nameEn: "Al-Mulk", ayahCount: 30)
                      )
                    ));
                  }
                ),
                const SizedBox(height: 16),
                _buildContinueLearningItem(
                  typeKey: "completed_surah",
                  title: "Surah Al-Faatiha",
                  currentAyah: 7,
                  totalAyahs: 7,
                  imagePath: "assets/images/others/onboarding_background.jpg",
                  isDark: isDark,
                  buttonTextKey: "recite_btn",
                  isCompleted: true,
                  t: t,
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => RecitationScreen(
                        surah: Surah(id: 1, number: 1, nameAr: "سُورَةُ ٱلْفَاتِحَةِ", nameEn: "Al-Faatiha", ayahCount: 7)
                      )
                    ));
                  }
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, user, int unreadCount, bool isDark, AppLocalizations t) {
    return Row(
      children: [
        CircleAvatar(
          radius: 26,
          backgroundColor: isDark ? Colors.white12 : Colors.grey[200],
          backgroundImage: user?.profileImageUrl != null
              ? NetworkImage(user!.profileImageUrl!)
              : const AssetImage('assets/images/others/user.png') as ImageProvider,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                t.t("assalamu_alaikum"),
                style: TextStyle(color: isDark ? Colors.white54 : Colors.grey[600], fontSize: 14),
              ),
              Text(
                user?.firstName ?? user?.displayName ?? t.t("name"),
                style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ],
          ),
        ),
        IconButton(
          icon: Stack(
            children: [
              Icon(Icons.notifications_none_rounded, color: isDark ? Colors.white : Colors.black, size: 30),
              if (unreadCount > 0)
                Positioned(
                  right: 2,
                  top: 2,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                    constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                    child: Text(
                      '$unreadCount',
                      style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const NotificationsScreen())),
        ),
      ],
    );
  }

  Widget _buildRecitationCard(BuildContext context, bool isDark, AppLocalizations t) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => RecitationScreen(
              surah: Surah(id: 1, number: 1, nameAr: "سُورَةُ ٱلْفَاتِحَةِ", nameEn: "Al-Faatiha", ayahCount: 7)
            ),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFF0D3D33),
          borderRadius: BorderRadius.circular(24),
          image: const DecorationImage(
            image: AssetImage('assets/images/others/background.jpg'),
            fit: BoxFit.cover,
            opacity: 0.15,
          ),
        ),
        padding: const EdgeInsets.symmetric(vertical: 30),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF14A38B).withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(
                  color: Color(0xFF14A38B),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.mic_none_rounded, color: Colors.white, size: 28),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              t.t("start_recitation"),
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
            ),
            const SizedBox(height: 8),
            Text(
              t.t("recitation_subtitle"),
              style: const TextStyle(color: Colors.white60, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsRow(bool isDark, AppLocalizations t, progress) {
    return Row(
      children: [
        Expanded(
          child: _buildStatItem(
            Icons.local_fire_department_rounded,
            "${progress?.currentStreak ?? 0} ${t.t("days")}",
            t.t("daily_streak"),
            isDark,
            iconColor: Colors.orange,
            subtitle: t.t("streak_keep_up"),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildStatItem(
            Icons.access_time_rounded,
            progress?.timeSpent.totalDisplay ?? "0m",
            t.t("time_spent"),
            isDark,
            iconColor: Colors.yellow.shade700,
            subtitle: t.t("today_focus"),
          ),
        ),
      ],
    );
  }

  Widget _buildStatItem(IconData icon, String value, String label, bool isDark, {required Color iconColor, required String subtitle}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: isDark ? null : Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor, size: 20),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.5),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(color: Colors.grey, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _buildCommunityCard(bool isDark, AppLocalizations t) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: isDark ? null : Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.groups_rounded, color: AppColors.secondary, size: 24),
              const SizedBox(width: 12),
              Text(
                t.t("community"),
                style: const TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 0.5),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            t.t("share_progress_community"),
            style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CommunityScreen())),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.primary.withOpacity(0.5)),
                  ),
                  child: Row(
                    children: [
                      Text(
                        t.t("explore_community"),
                        style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward_rounded, color: AppColors.primary, size: 16),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              _buildAvatarStack(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAvatarStack() {
    return SizedBox(
      width: 70,
      height: 30,
      child: Stack(
        children: [
          _buildSmallAvatar(0),
          Positioned(left: 15, child: _buildSmallAvatar(1)),
          Positioned(left: 30, child: _buildSmallAvatar(2)),
        ],
      ),
    );
  }

  Widget _buildSmallAvatar(int index) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.black, width: 2),
      ),
      child: const CircleAvatar(
        radius: 13,
        backgroundImage: AssetImage('assets/images/others/user.png'),
      ),
    );
  }

  Widget _buildContinueLearningItem({
    required String typeKey,
    required String title,
    required int currentAyah,
    required int totalAyahs,
    required String imagePath,
    required bool isDark,
    required String buttonTextKey,
    bool isCompleted = false,
    required AppLocalizations t,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: isDark ? null : Border.all(color: Colors.grey[200]!),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t.t(typeKey),
                    style: const TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Text(t.t("verses"), style: const TextStyle(color: Colors.grey, fontSize: 12)),
                      const Spacer(),
                      Text("$currentAyah", style: TextStyle(color: isDark ? Colors.white : Colors.black, fontSize: 12, fontWeight: FontWeight.bold)),
                      if (!isCompleted) ...[
                        const SizedBox(width: 8),
                        Text("$totalAyahs", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ],
                  ),
                  const SizedBox(height: 8),
                  Stack(
                    children: [
                      Container(
                        height: 6,
                        width: double.infinity,
                        decoration: BoxDecoration(color: isDark ? Colors.white10 : Colors.grey[200], borderRadius: BorderRadius.circular(10)),
                      ),
                      FractionallySizedBox(
                        widthFactor: currentAyah / totalAyahs,
                        child: Container(
                          height: 6,
                          decoration: BoxDecoration(
                            color: isCompleted ? AppColors.secondary : AppColors.primary,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white10 : Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                      border: isDark ? Border.all(color: Colors.white24) : null,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          t.t(buttonTextKey),
                          style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        const SizedBox(width: 8),
                        Icon(isCompleted ? Icons.sync : Icons.play_arrow_rounded, color: isDark ? Colors.white : Colors.black, size: 18),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 20),
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(imagePath, width: 100, height: 100, fit: BoxFit.cover),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, bool isDark) {
    return Text(
      title,
      style: TextStyle(
        color: isDark ? Colors.white : Colors.black,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
