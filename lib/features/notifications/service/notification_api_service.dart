import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_client.dart';
import '../models/notification_model.dart';

final notificationApiServiceProvider = Provider<NotificationApiService>((ref) {
  return NotificationApiService(ref.watch(apiClientProvider));
});

class NotificationApiService {
  final Dio _dio;
  NotificationApiService(this._dio);

  Future<List<AppNotification>> getNotifications() async {
    final response = await _dio.get("/notifications/notifications/");
    return (response.data as List).map((e) => AppNotification.fromJson(e)).toList();
  }

  Future<int> getUnreadCount() async {
    final response = await _dio.get("/notifications/notifications/unread-count");
    // Assuming response.data is the count or has a count field
    return response.data is int ? response.data : response.data['count'] ?? 0;
  }

  Future<void> markAllRead() async {
    await _dio.post("/notifications/notifications/mark-all-read");
  }

  Future<void> markAsRead(int id) async {
    await _dio.post("/notifications/notifications/$id/read");
  }

  Future<void> deleteNotification(int id) async {
    await _dio.delete("/notifications/notifications/$id");
  }
}
