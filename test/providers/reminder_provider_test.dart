import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:restoran_app/providers/reminder_provider.dart';
import 'package:restoran_app/core/notify/notification_service.dart';

class _FakeService extends Mock implements NotificationService {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Reminder: set(true/false) memanggil init() dan toggle on/off',
      () async {
    SharedPreferences.setMockInitialValues({});

    final svc = _FakeService();
    // stub semua method async yang dipanggil provider
    when(() => svc.init()).thenAnswer((_) async {});

    // siapkan stub schedule/cancel non-plugin
    var scheduled = false;
    var canceled = false;

    final rp = ReminderProvider(
      service: svc,
      schedule: () async {
        scheduled = true;
      },
      cancelWork: () async {
        canceled = true;
      },
    );

    await rp.set(true);
    verify(() => svc.init()).called(1);
    expect(scheduled, isTrue);
    expect(rp.on, isTrue);

    await rp.set(false);
    expect(canceled, isTrue);
    expect(rp.on, isFalse);
  });
}
