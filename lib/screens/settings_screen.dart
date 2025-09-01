import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restoran_app/providers/theme_provider.dart';
import 'package:restoran_app/providers/reminder_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final reminderProvider = context.watch<ReminderProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        children: [
          const Text('Tema Aplikasi',
              style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          SegmentedButton<ThemeMode>(
            segments: const [
              ButtonSegment(
                value: ThemeMode.light,
                icon: Icon(Icons.light_mode),
                label: Text('Light'),
              ),
              ButtonSegment(
                value: ThemeMode.dark,
                icon: Icon(Icons.dark_mode),
                label: Text('Dark'),
              ),
              ButtonSegment(
                value: ThemeMode.system,
                icon: Icon(Icons.settings),
                label: Text('System'),
              ),
            ],
            multiSelectionEnabled: false,
            selected: {themeProvider.mode},
            onSelectionChanged: (sel) {
              context.read<ThemeProvider>().set(sel.first);
            },
          ),
          const SizedBox(height: 16),
          const Divider(),
          SwitchListTile.adaptive(
            title: const Text('Daily Reminder (11:00 AM)'),
            value: reminderProvider.on,
            onChanged: (v) => context.read<ReminderProvider>().set(v),
          ),
        ],
      ),
    );
  }
}
