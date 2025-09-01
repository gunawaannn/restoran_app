import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workmanager/workmanager.dart';

import '../core/notify/notification_service.dart';
import '../core/notify/scheduler.dart' show scheduleDailyAt11;
import '../core/notify/workmanager_tasks.dart' show kDailyUniqueName;

class ReminderProvider extends ChangeNotifier {
  static const _k = 'daily_reminder_on';
  bool on = false;

  final NotificationService _service;

  // Fungsi yang bisa di-inject (memudahkan unit test)
  final Future<void> Function() _schedule;
  final Future<void> Function() _cancelWork;

  ReminderProvider({
    NotificationService? service,
    Future<void> Function()? schedule,
    Future<void> Function()? cancelWork,
  })  : _service = service ?? NotificationService(),
        _schedule = schedule ?? scheduleDailyAt11,
        _cancelWork = cancelWork ??
            (() => Workmanager().cancelByUniqueName(kDailyUniqueName));

  Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    on = p.getBool(_k) ?? false;
    if (on) {
      await _service.init();
      await _schedule();
    }
    notifyListeners();
  }

  /// Set ON/OFF reminder + persist + daftarkan/batalkan WorkManager.
  Future<void> set(bool value) async {
    on = value;
    notifyListeners();

    final p = await SharedPreferences.getInstance();
    await p.setBool(_k, on);

    if (on) {
      await _service.init();
      await _schedule();
    } else {
      await _cancelWork();
    }
  }
}
