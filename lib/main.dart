import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:restoran_app/providers/favorites_provider.dart';
import 'package:restoran_app/providers/theme_provider.dart';
import 'package:restoran_app/providers/restaurant_list_provider.dart';
import 'package:restoran_app/screens/home_screen.dart';
import 'package:restoran_app/providers/tab_provider.dart';
import 'package:restoran_app/screens/settings_screen.dart';
import 'package:restoran_app/core/notify/notification_service.dart';
import 'package:restoran_app/providers/reminder_provider.dart';
import 'package:restoran_app/core/notify/nav.dart';
import 'package:restoran_app/screens/restaurant_detail_screen.dart';
import 'package:restoran_app/core/notify/workmanager_tasks.dart';
import 'package:workmanager/workmanager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi Workmanager lebih dulu (boleh di sini)
  await Workmanager().initialize(callbackDispatcher);

  // Render UI
  runApp(const RestoranApp());

  // Init notifikasi setelah UI siap, agar navigatorKey sudah available.
  WidgetsBinding.instance.addPostFrameCallback((_) {
    NotificationService().init(); // tidak perlu await
  });
}

class RestoranApp extends StatelessWidget {
  const RestoranApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()..load()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()..load()),
        ChangeNotifierProvider(create: (_) => RestaurantListProvider()..load()),
        ChangeNotifierProvider(create: (_) => TabProvider()),
        ChangeNotifierProvider(create: (_) => ReminderProvider()..load()),
      ],
      child: Builder(
        builder: (context) {
          final mode = context.watch<ThemeProvider>().mode;

          // Definisikan ColorScheme sekali, lalu pakai di ThemeData
          final light = ColorScheme.fromSeed(
            seedColor: Colors.teal,
            brightness: Brightness.light,
          );
          final dark = ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
            brightness: Brightness.dark,
          );

          return MaterialApp(
            title: 'Restoran App',
            debugShowCheckedModeBanner: false,
            navigatorKey: navigatorKey,
            themeMode: mode,

            // THEME
            theme: ThemeData(
              useMaterial3: true,
              colorScheme: light,
              textTheme: GoogleFonts.poppinsTextTheme().apply(
                bodyColor: light.onSurface,
                displayColor: light.onSurface,
              ),
            ),
            darkTheme: ThemeData(
              useMaterial3: true,
              colorScheme: dark,
              textTheme: GoogleFonts.poppinsTextTheme().apply(
                bodyColor: dark.onSurface,
                displayColor: dark.onSurface,
              ),
            ),

            // ROUTING
            onGenerateRoute: (settings) {
              if (settings.name == '/restaurant_detail') {
                final id = settings.arguments as String; // dari payload notif
                return MaterialPageRoute(
                  builder: (_) => RestaurantDetailScreen(restaurantId: id),
                );
              }
              return null; // fallback ke routes/home
            },
            routes: {
              '/settings': (_) => const SettingsScreen(),
            },
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}
