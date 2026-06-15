import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../services/notification_service.dart';

class NotificationSettingsView extends GetView<NotificationService> {
  const NotificationSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(NotificationService());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() {
              if (!controller.isInitialized) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        const CircularProgressIndicator(),
                        const SizedBox(width: 16),
                        Text('Initializing notifications...'),
                      ],
                    ),
                  ),
                );
              }
              return const SizedBox.shrink();
            }),
            Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Text(
                      'Notification Configuration',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.indigo,
                          ),
                    ),
                  ),
                  SwitchListTile(
                    title: const Text('Push Notifications'),
                    subtitle: const Text('Receive alerts from the app'),
                    secondary: const Icon(Icons.notifications_active,
                        color: Colors.indigo),
                    value: true,
                    onChanged: (val) {
                      Get.snackbar(
                        'Notifications',
                        val ? 'Notifications enabled' : 'Notifications disabled',
                      );
                    },
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Sound'),
                    subtitle: const Text('Play sound for notifications'),
                    secondary:
                        const Icon(Icons.volume_up, color: Colors.indigo),
                    value: true,
                    onChanged: (val) {},
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Vibration'),
                    subtitle: const Text('Vibrate on notification'),
                    secondary:
                        const Icon(Icons.vibration, color: Colors.indigo),
                    value: true,
                    onChanged: (val) {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: controller.showTestNotification,
                icon: const Icon(Icons.notifications),
                label: const Text('Send Test Notification',
                    style: TextStyle(fontSize: 16)),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: Text(
                'Tap the button above to trigger a test notification',
                style: TextStyle(color: Colors.grey[500]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
