import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/auth/service/auth_service.dart';
import '../../features/notifications/state/notification_state.dart';

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService(ref);
});

class NotificationService {
  final Ref _ref;
  final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();

  NotificationService(this._ref);

  Future<void> init() async {
    // Safely check if Firebase is initialized before accessing FirebaseMessaging
    try {
      if (Firebase.apps.isEmpty) {
        debugPrint("NotificationService: Firebase not initialized yet.");
        return;
      }

      final fcm = FirebaseMessaging.instance;
      
      NotificationSettings settings = await fcm.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        String? token;
        try {
          token = await fcm.getToken().timeout(const Duration(seconds: 10));
        } catch (e) {
          debugPrint("Failed to get FCM token: $e");
        }
        
        if (token != null) {
          await _registerToken(token);
        }

        fcm.onTokenRefresh.listen(_registerToken);

        FirebaseMessaging.onMessage.listen((message) {
          _showLocalNotification(message);
          _ref.read(notificationProvider.notifier).fetchNotifications();
        });

        FirebaseMessaging.onMessageOpenedApp.listen((message) {
          // Handle notification click
        });
        
        const AndroidInitializationSettings initializationSettingsAndroid =
            AndroidInitializationSettings('@mipmap/ic_launcher');
        const DarwinInitializationSettings initializationSettingsDarwin =
            DarwinInitializationSettings();
        const InitializationSettings initializationSettings = InitializationSettings(
          android: initializationSettingsAndroid,
          iOS: initializationSettingsDarwin,
        );
        await _localNotifications.initialize(
          initializationSettings,
          onDidReceiveNotificationResponse: (details) {
            // Handle local notification click
          },
        );
      }
    } catch (e) {
      debugPrint("NotificationService init error: $e");
    }
  }

  Future<void> _registerToken(String token) async {
    try {
      await _ref.read(authServiceProvider).updateDeviceToken(
            token: token,
            deviceType: Platform.isAndroid ? "android" : "ios",
          );
    } catch (e) {
      debugPrint("Failed to register token: $e");
    }
  }

  void _showLocalNotification(RemoteMessage message) {
    RemoteNotification? notification = message.notification;
    if (notification != null) {
      _localNotifications.show(
        notification.hashCode,
        notification.title,
        notification.body,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'high_importance_channel',
            'High Importance Notifications',
            importance: Importance.max,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(),
        ),
      );
    }
  }
}
