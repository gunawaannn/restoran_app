import 'package:workmanager/workmanager.dart';
import 'workmanager_tasks.dart';

Duration _delayToNext11() {
  final now = DateTime.now();
  var target = DateTime(now.year, now.month, now.day, 11);
  if (target.isBefore(now)) target = target.add(const Duration(days: 1));
  return target.difference(now);
}

Future<void> scheduleDailyAt11() async {
  await Workmanager().cancelByUniqueName(kDailyUniqueName);
  await Workmanager().registerPeriodicTask(
    kDailyUniqueName, // uniqueName
    kDailyTaskName, // taskName
    initialDelay: _delayToNext11(),
    frequency: const Duration(days: 1),
    constraints: Constraints(networkType: NetworkType.connected),
    // tanpa existingPeriodicWorkPolicy → aman lintas versi plugin
  );
}
