import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/localization/app_localizations.dart';
import '../state/notification_state.dart';
import '../models/notification_model.dart';
import 'package:intl/intl.dart';

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  String activeFilter = 'All';

  @override
  Widget build(BuildContext context) {
    final notificationState = ref.watch(notificationProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: AppBar(
        title: Text(
          t.t("notifications"),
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
      body: Column(
        children: [
          _buildFilterBar(isDark, notificationState.unreadCount, t),
          Expanded(
            child: notificationState.isLoading
                ? const Center(child: CircularProgressIndicator())
                : _buildNotificationList(notificationState.notifications, isDark, t),
          ),
          if (notificationState.notifications.isNotEmpty) _buildClearAll(isDark, t),
        ],
      ),
    );
  }

  Widget _buildFilterBar(bool isDark, int unreadCount, AppLocalizations t) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        children: [
          _FilterChip(
            label: t.t("all"),
            isActive: activeFilter == 'All',
            onTap: () => setState(() => activeFilter = 'All'),
            isDark: isDark,
          ),
          const SizedBox(width: 12),
          _FilterChip(
            label: t.t("unread"),
            count: unreadCount,
            isActive: activeFilter == 'Unread',
            onTap: () => setState(() => activeFilter = 'Unread'),
            isDark: isDark,
          ),
          const SizedBox(width: 12),
          _FilterChip(
            label: t.t("challenges"),
            isActive: activeFilter == 'Challenges',
            onTap: () => setState(() => activeFilter = 'Challenges'),
            isDark: isDark,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationList(List<AppNotification> notifications, bool isDark, AppLocalizations t) {
    if (notifications.isEmpty) {
      return Center(
        child: Text(
          t.t("no_notifications"),
          style: TextStyle(color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary),
        ),
      );
    }

    final filtered = activeFilter == 'Unread'
        ? notifications.where((n) => !n.isRead).toList()
        : notifications;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));

    final todayNotifs = filtered.where((n) => n.createdAt.isAfter(today)).toList();
    final yesterdayNotifs = filtered.where((n) => n.createdAt.isAfter(yesterday) && n.createdAt.isBefore(today)).toList();
    final olderNotifs = filtered.where((n) => n.createdAt.isBefore(yesterday)).toList();

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        if (todayNotifs.isNotEmpty) ...[
          _buildSectionHeader(t.t("today"), isDark, t, showMarkAll: true),
          ...todayNotifs.map((n) => _NotificationTile(
                notification: n,
                isDark: isDark,
                onTap: () => ref.read(notificationProvider.notifier).markAsRead(n.id),
              )),
        ],
        if (yesterdayNotifs.isNotEmpty) ...[
          const SizedBox(height: 24),
          _buildSectionHeader(t.t("yesterday"), isDark, t),
          ...yesterdayNotifs.map((n) => _NotificationTile(
                notification: n,
                isDark: isDark,
                onTap: () => ref.read(notificationProvider.notifier).markAsRead(n.id),
              )),
        ],
        if (olderNotifs.isNotEmpty) ...[
          const SizedBox(height: 24),
          _buildSectionHeader(t.t("older"), isDark, t),
          ...olderNotifs.map((n) => _NotificationTile(
                notification: n,
                isDark: isDark,
                onTap: () => ref.read(notificationProvider.notifier).markAsRead(n.id),
              )),
        ],
        const SizedBox(height: 100),
      ],
    );
  }

  Widget _buildSectionHeader(String title, bool isDark, AppLocalizations t, {bool showMarkAll = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
              fontSize: 14,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          if (showMarkAll)
            GestureDetector(
              onTap: () => ref.read(notificationProvider.notifier).markAllAsRead(),
              child: Text(
                t.t("mark_all_as_read"),
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildClearAll(bool isDark, AppLocalizations t) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.delete_outline, size: 20, color: isDark ? Colors.grey : Colors.grey[600]),
          const SizedBox(width: 8),
          Text(
            t.t("clear_all_notifications"),
            style: TextStyle(
              color: isDark ? Colors.grey : Colors.grey[600],
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final int? count;
  final bool isActive;
  final VoidCallback onTap;
  final bool isDark;

  const _FilterChip({
    required this.label,
    this.count,
    required this.isActive,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primary : (isDark ? AppColors.darkCard : Colors.white),
          borderRadius: BorderRadius.circular(25),
          border: !isActive ? Border.all(color: isDark ? Colors.transparent : Colors.grey[300]!) : null,
          boxShadow: isActive ? [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4))] : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                color: isActive ? Colors.white : (isDark ? Colors.white : Colors.black),
                fontWeight: FontWeight.bold,
              ),
            ),
            if (count != null && count! > 0) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '$count',
                  style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final AppNotification notification;
  final bool isDark;
  final VoidCallback onTap;

  const _NotificationTile({required this.notification, required this.isDark, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: isDark ? null : Border.all(color: Colors.grey[200]!),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: _getIconColor().withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(_getIcon(), color: _getIconColor(), size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        notification.title,
                        style: TextStyle(
                          color: isDark ? Colors.white : Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        _getTimeAgo(notification.createdAt),
                        style: TextStyle(
                          color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    notification.message,
                    style: TextStyle(
                      color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            if (!notification.isRead)
              Container(
                width: 8,
                height: 8,
                margin: const EdgeInsets.only(top: 6, left: 8),
                decoration: const BoxDecoration(
                  color: AppColors.secondary,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }

  IconData _getIcon() {
    switch (notification.type.toLowerCase()) {
      case 'goal': return Icons.check_circle;
      case 'streak': return Icons.local_fire_department;
      case 'challenge': return Icons.groups;
      case 'achievement': return Icons.notifications;
      case 'library': return Icons.menu_book;
      default: return Icons.notifications;
    }
  }

  Color _getIconColor() {
    switch (notification.type.toLowerCase()) {
      case 'goal': return Colors.green;
      case 'streak': return Colors.orange;
      case 'challenge': return Colors.blue;
      default: return AppColors.primary;
    }
  }

  String _getTimeAgo(DateTime dateTime) {
    final diff = DateTime.now().difference(dateTime);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return DateFormat('MMM d').format(dateTime);
  }
}
