import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final NotificationService _i = NotificationService._();
  NotificationService._();
  factory NotificationService() => _i;

  final _fln = FlutterLocalNotificationsPlugin();

  Future<void> init({bool askPermission = true}) async {
    const init = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(),
    );
    await _fln.initialize(init);

    final android = _fln.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();

    if (askPermission) {
      await android?.requestNotificationsPermission();
    }

    const channel = AndroidNotificationChannel(
      'daily_channel',
      'Daily Reminder',
      description: 'Pengingat harian',
      importance: Importance.high,
    );
    await android?.createNotificationChannel(channel);
  }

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
