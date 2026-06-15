import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';

class SettingsMenuView extends GetView<AuthController> {
  const SettingsMenuView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.dark_mode, color: Colors.indigo),
                    title: const Text('Appearance'),
                    subtitle: const Text('Theme and display settings'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Get.toNamed('/settings-screen'),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.notifications, color: Colors.indigo),
                    title: const Text('Notifications'),
                    subtitle: const Text('Configure notification alerts'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Get.toNamed('/notifications'),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.favorite, color: Colors.red),
                    title: const Text('Favorites'),
                    subtitle: const Text('View your saved items'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Get.toNamed('/favorites'),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.info_outline, color: Colors.indigo),
                    title: const Text('About'),
                    subtitle: const Text('Capstone App v1.0.0'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: controller.logout,
                icon: const Icon(Icons.logout, color: Colors.red),
                label: const Text('Logout',
                    style: TextStyle(color: Colors.red)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.red),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
