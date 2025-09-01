import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:restoran_app/providers/theme_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('ThemeProvider: persist ke SharedPreferences & load kembali', () async {
    SharedPreferences.setMockInitialValues({});
    final tp = ThemeProvider();

    await tp.set(ThemeMode.dark);
    expect(tp.mode, ThemeMode.dark);

    tp.toggle(); // dark -> light
    expect(tp.mode, ThemeMode.light);

    final tp2 = ThemeProvider(); // reload dari prefs
    await tp2.load();
    expect(tp2.mode, ThemeMode.light);
  });
}
