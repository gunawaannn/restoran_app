import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:restoran_app/core/notify/nav.dart';

class NotificationService {
  static final NotificationService _i = NotificationService._();
  NotificationService._();
  factory NotificationService() => _i;

  final _fln = FlutterLocalNotificationsPlugin();

  // ==== NAV HELPER ===========================================================
  static void _goToDetail(String? payload) {
    if (payload == null || payload.isEmpty) return;
    navigatorKey.currentState
        ?.pushNamed('/restaurant_detail', arguments: payload);
  }

  // Dipanggil saat user men-tap notif ketika app background/terminated (Android)
  @pragma('vm:entry-point')
  static void onBgTap(NotificationResponse r) => _goToDetail(r.payload);

  // ==== INIT ================================================================
  Future<void> init({bool askPermission = true}) async {
    const init = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(),
    );

    await _fln.initialize(
      init,
      // Tap saat app foreground
      onDidReceiveNotificationResponse: (r) => _goToDetail(r.payload),
      // Tap saat app background/terminated (Android)
      onDidReceiveBackgroundNotificationResponse: onBgTap,
    );

    // Minta izin notifikasi (Android 13+) & iOS (opsional)
    final android = _fln.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();

    if (askPermission) {
      await android?.requestNotificationsPermission();
    }

    // Channel Android
    const channel = AndroidNotificationChannel(
      'daily_channel',
      'Daily Reminder',
      description: 'Pengingat harian',
      importance: Importance.high,
    );
    await android?.createNotificationChannel(channel);

    // Jika app diluncurkan karena tap notifikasi (terminated)
    final launch = await _fln.getNotificationAppLaunchDetails();
    if (launch?.didNotificationLaunchApp ?? false) {
      _goToDetail(launch!.notificationResponse?.payload);
    }
  }

  // ==== SHOW ================================================================
  Future<void> showSimple({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'daily_channel',
        'Daily Reminder',
        channelDescription: 'Pengingat harian',
        importance: Importance.high,
        priority: Priority.high,
      ),
      iOS: DarwinNotificationDetails(),
    );
    await _fln.show(id, title, body, details, payload: payload);
  }
}
