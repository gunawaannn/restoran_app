import 'dart:math';
import 'dart:ui';
import 'package:flutter/widgets.dart';
import 'package:workmanager/workmanager.dart';
import 'package:restoran_app/services/restaurant_api.dart';
import 'package:restoran_app/core/notify/notification_service.dart';

const kDailyTaskName = 'daily_11_random_restaurant'; // taskName
const kDailyUniqueName = 'daily_11_work'; // uniqueName

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, input) async {
    WidgetsFlutterBinding.ensureInitialized();
    DartPluginRegistrant.ensureInitialized(); // <— penting di background isolate

    await NotificationService().init(askPermission: false);

    // Ping notif biar kelihatan callback masuk
    await NotificationService().showSimple(
      id: 1,
      title: 'Workmanager OK',
      body: 'Task: $task',
    );

    if (task == kDailyTaskName) {
      try {
        final api = RestaurantApi();
        final list = await api.fetchList();
        if (list.isNotEmpty) {
          final r = list[Random().nextInt(list.length)];
          await NotificationService().showSimple(
            id: 2200,
            title: 'Rekomendasi siang ini',
            body: '${r.name} • ${r.city} • ⭐ ${r.rating}',
            payload: r.id, // ← akan dipakai untuk buka detail
          );
        }
      } catch (_) {
        // diamkan saja agar tidak spam retry
      }
    }
    return true;
  });
}
