import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:restoran_app/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Buka Settings dan ubah tema ke Dark', (tester) async {
    await app.main();
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();

    final m = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(m.darkTheme?.brightness, Brightness.dark);
  });
}
