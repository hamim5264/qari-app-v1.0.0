import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../state/leaderboard_state.dart';
import '../models/leaderboard_model.dart';

class LeaderboardScreen extends ConsumerStatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  ConsumerState<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends ConsumerState<LeaderboardScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(leaderboardProvider.notifier).fetchLeaderboard());
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(leaderboardProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: AppBar(
        title: const Text("Leaderboard", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: isDark ? Colors.white : Colors.black, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: state.isLoading && state.data == null
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () => ref.read(leaderboardProvider.notifier).fetchLeaderboard(),
              child: Column(
                children: [
                  if (state.data != null && state.data!.top3.isNotEmpty)
                    _buildTop3(state.data!.top3, isDark),
                  Expanded(
                    child: ListView.builder(
                      itemCount: state.data?.rankings.length ?? 0,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemBuilder: (context, index) {
                        final entry = state.data!.rankings[index];
                        return _buildRankTile(entry, isDark, index + 4);
                      },
                    ),
                  ),
                  _buildCurrentUserRank(state.data?.currentUser, isDark),
                ],
              ),
            ),
    );
  }

  Widget _buildTop3(List<LeaderboardEntry> top3, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (top3.length > 1) _buildPodiumItem(top3[1], 2, isDark),
          if (top3.isNotEmpty) _buildPodiumItem(top3[0], 1, isDark),
          if (top3.length > 2) _buildPodiumItem(top3[2], 3, isDark),
        ],
      ),
    );
  }

  Widget _buildPodiumItem(LeaderboardEntry entry, int rank, bool isDark) {
    final double avatarRadius = rank == 1 ? 44 : 34;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (rank == 1) const Icon(Icons.workspace_premium, color: AppColors.secondary, size: 24),
        const SizedBox(height: 8),
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: rank == 1 
                  ? const LinearGradient(colors: [AppColors.secondary, Colors.orange])
                  : LinearGradient(colors: [Colors.grey.shade400, Colors.grey.shade600]),
              ),
              child: CircleAvatar(
                radius: avatarRadius,
                backgroundImage: entry.profileImageUrl != null
                    ? NetworkImage(entry.profileImageUrl!)
                    : const AssetImage('assets/images/others/user.png') as ImageProvider,
              ),
            ),
            Positioned(
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: rank == 1 ? AppColors.secondary : Colors.grey[800],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text("$rank", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(entry.name, style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 14)),
        Text("${(entry.accuracy * 100).toInt()}% Accuracy", style: const TextStyle(color: AppColors.primary, fontSize: 11, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildRankTile(LeaderboardEntry entry, bool isDark, int fallbackRank) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: isDark ? null : Border.all(color: Colors.grey[100]!),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 32,
            child: Text("${entry.rank ?? fallbackRank}", style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 14)),
          ),
          CircleAvatar(
            radius: 22,
            backgroundImage: entry.profileImageUrl != null
                ? NetworkImage(entry.profileImageUrl!)
                : const AssetImage('assets/images/others/user.png') as ImageProvider,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(entry.name, style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 15)),
                Text("${entry.recitations} recitations", style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Text("${(entry.accuracy * 100).toInt()}%", style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 14)),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentUserRank(CurrentUserRank? current, bool isDark) {
    if (current == null) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 20, offset: const Offset(0, -5))],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            const CircleAvatar(radius: 24, backgroundColor: Colors.white24, backgroundImage: AssetImage('assets/images/others/user.png')),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text("Your Rank", style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500)),
                  Text(current.rank != null ? "#${current.rank}" : current.message ?? "N/A", 
                       style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 18),
          ],
        ),
      ),
    );
  }
}
