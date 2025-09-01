import 'package:flutter/material.dart';
import 'package:workmanager/workmanager.dart';
import 'package:restoran_app/core/notify/notification_service.dart';
import 'package:restoran_app/core/notify/workmanager_tasks.dart';

class NotificationTestScreen extends StatelessWidget {
  const NotificationTestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tes Notifikasi')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ElevatedButton(
            onPressed: () async {
              await NotificationService().init();
              await NotificationService().showSimple(
                id: 1,
                title: 'Tes Langsung',
                body: 'Notif ini muncul tanpa Workmanager ✅',
              );
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Notif langsung dikirim!')),
                );
              }
            },
            child: const Text('🔔 Tes Notifikasi Langsung'),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () async {
              await Workmanager().registerOneOffTask(
                'test10s',
                kDailyTaskName,
                initialDelay: const Duration(seconds: 10),
              );
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text('Task Workmanager dijalankan (10s)...')),
                );
              }
            },
            child: const Text('⏱️ Tes Notifikasi via Workmanager (10 detik)'),
          ),
        ],
      ),
    );
  }
}
