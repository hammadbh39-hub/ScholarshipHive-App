import 'dart:async';
import 'dart:convert';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'pms_service.dart';
import '../screens/student_task_detail_screen.dart';
import '../screens/notification_center_screen.dart';

/// Top-level background message handler for FCM (must be a top-level function).
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  try {
    await Firebase.initializeApp();
  } catch (_) {}
  debugPrint('[NotificationService] Handling background message: ${message.messageId}');
}

/// Central Push Notification Service managing Firebase Cloud Messaging
/// and local foreground heads-up notification display for ScholarshipHive.
class PmsNotificationService {
  static final PmsNotificationService _instance = PmsNotificationService._internal();
  factory PmsNotificationService() => _instance;
  static PmsNotificationService get instance => _instance;

  PmsNotificationService._internal();

  final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifs = FlutterLocalNotificationsPlugin();

  bool _initialized = false;
  String? _fcmToken;

  String? get fcmToken => _fcmToken;

  /// Global navigator key to enable deep-linking from notifications.
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  /// Notification Android Channel Specification
  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'pms_high_importance_channel',
    'PMS Processing Alerts',
    description: 'High-priority notifications for ScholarshipHive PMS task assignments and status updates.',
    importance: Importance.high,
    playSound: true,
    enableVibration: true,
  );

  static bool get isAndroidPlatform =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  static bool get supportsLocalNotifications =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  @visibleForTesting
  static String resolvePlatformName({
    bool? isWebOverride,
    TargetPlatform? platformOverride,
  }) {
    final onWeb = isWebOverride ?? kIsWeb;
    if (onWeb) return 'web';
    final platform = platformOverride ?? defaultTargetPlatform;
    if (platform == TargetPlatform.android) return 'android';
    if (platform == TargetPlatform.iOS) return 'ios';
    return 'web';
  }

  /// Initialize Firebase Cloud Messaging and local notification channels.
  Future<void> initialize() async {
    if (_initialized) return;

    try {
      // 1. Request permissions on Android 13+ & iOS
      NotificationSettings settings = await _fcm.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );

      debugPrint('[NotificationService] User granted permission: ${settings.authorizationStatus}');

      // 2. Set background handler
      if (!kIsWeb) {
        FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
      }

      // 3. Configure local notifications for Android/iOS foreground heads-up banners
      if (supportsLocalNotifications) {
        const AndroidInitializationSettings androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
        const DarwinInitializationSettings iosInit = DarwinInitializationSettings();
        const InitializationSettings initSettings = InitializationSettings(android: androidInit, iOS: iosInit);

        await _localNotifs.initialize(
          initSettings,
          onDidReceiveNotificationResponse: (NotificationResponse response) {
            _handleNotificationClick(response.payload);
          },
        );

        // Create Android Notification Channel
        if (isAndroidPlatform) {
          await _localNotifs
              .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
              ?.createNotificationChannel(_channel);
        }
      }

      // 4. Get FCM Device Token
      _fcmToken = await _fcm.getToken();
      debugPrint('[NotificationService] FCM Token: $_fcmToken');

      // 5. Register with PMS backend if authenticated
      if (_fcmToken != null) {
        _syncTokenWithBackend(_fcmToken!);
      }

      // Listen for token refresh
      _fcm.onTokenRefresh.listen((String newToken) {
        _fcmToken = newToken;
        _syncTokenWithBackend(newToken);
      });

      // 6. Listen to foreground FCM messages
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        debugPrint('[NotificationService] Foreground message received: ${message.notification?.title}');
        _showForegroundNotification(message);
      });

      // 7. Handle notification clicks that opened the app from background/terminated
      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        debugPrint('[NotificationService] Notification opened from background: ${message.data}');
        _processClickData(message.data);
      });

      // Check if launched by tapping a notification
      RemoteMessage? initialMessage = await _fcm.getInitialMessage();
      if (initialMessage != null) {
        _processClickData(initialMessage.data);
      }

      _initialized = true;
    } catch (e) {
      debugPrint('[NotificationService] Initialization error: $e');
    }
  }

  /// Display a heads-up banner when notification arrives in foreground.
  Future<void> _showForegroundNotification(RemoteMessage message) async {
    if (!supportsLocalNotifications) return;

    RemoteNotification? notification = message.notification;
    AndroidNotification? android = message.notification?.android;

    if (notification != null) {
      final payloadData = Map<String, dynamic>.from(message.data);
      await _localNotifs.show(
        notification.hashCode,
        notification.title,
        notification.body,
        NotificationDetails(
          android: AndroidNotificationDetails(
            _channel.id,
            _channel.name,
            channelDescription: _channel.description,
            icon: android?.smallIcon ?? '@mipmap/ic_launcher',
            importance: Importance.high,
            priority: Priority.high,
            playSound: true,
          ),
        ),
        payload: jsonEncode(payloadData),
      );
    }
  }

  /// Handle navigation on notification tap.
  void _handleNotificationClick(String? payload) {
    if (payload == null || payload.trim().isEmpty) {
      _navigateToNotificationCenter();
      return;
    }

    try {
      final decoded = jsonDecode(payload);
      if (decoded is Map<String, dynamic>) {
        _processClickData(decoded);
        return;
      }
    } catch (_) {}

    final int? taskId = int.tryParse(payload.trim());
    if (taskId != null && taskId > 0) {
      _navigateToTask(taskId);
    } else {
      _navigateToNotificationCenter();
    }
  }

  /// Process data payload from FCM or local notification response.
  void _processClickData(Map<String, dynamic> data) {
    final type = data['type']?.toString().toLowerCase() ?? '';
    final taskIdStr = data['student_task_id']?.toString() ??
        ((type == 'task_assigned' || type == 'task') ? data['target_id']?.toString() : null);

    final int? taskId = taskIdStr != null ? int.tryParse(taskIdStr.trim()) : null;
    if (taskId != null && taskId > 0) {
      _navigateToTask(taskId);
    } else {
      _navigateToNotificationCenter();
    }
  }

  void _navigateToTask(int taskId) {
    debugPrint('[NotificationService] Navigating to StudentTaskDetailScreen for student_task_id: $taskId');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      navigatorKey.currentState?.push(
        MaterialPageRoute(
          builder: (_) => StudentTaskDetailScreen(studentTaskId: taskId),
        ),
      );
    });
  }

  void _navigateToNotificationCenter() {
    debugPrint('[NotificationService] Navigating to NotificationCenterScreen');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      navigatorKey.currentState?.push(
        MaterialPageRoute(
          builder: (_) => const NotificationCenterScreen(),
        ),
      );
    });
  }

  /// Public method to sync device token with PMS backend.
  Future<void> syncWithBackend() async {
    try {
      _fcmToken ??= await _fcm.getToken();
      if (_fcmToken != null && _fcmToken!.isNotEmpty) {
        await _syncTokenWithBackend(_fcmToken!);
      }
    } catch (e) {
      debugPrint('[NotificationService] syncWithBackend error: $e');
    }
  }

  /// Synchronize device token with PMS backend.
  Future<void> _syncTokenWithBackend(String token) async {
    try {
      await PmsService.instance.registerDeviceToken(
        token: token,
        platform: resolvePlatformName(),
      );
    } catch (e) {
      debugPrint('[NotificationService] Token sync error: $e');
    }
  }

  /// Deactivate token on user logout.
  Future<void> deactivateToken() async {
    if (_fcmToken != null) {
      try {
        await PmsService.instance.deactivateDeviceToken(_fcmToken!);
      } catch (_) {}
    }
  }
}
