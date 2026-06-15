import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/settings_controller.dart';

class SettingsScreenView extends GetView<SettingsController> {
  const SettingsScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Appearance'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Text(
                      'Display Settings',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.indigo,
                          ),
                    ),
                  ),
                  Obx(() => SwitchListTile(
                        title: const Text('Dark Mode'),
                        subtitle: Text(
                          controller.isDarkMode.value
                              ? 'Dark theme is active'
                              : 'Light theme is active',
                        ),
                        secondary: Icon(
                          controller.isDarkMode.value
                              ? Icons.dark_mode
                              : Icons.light_mode,
                          color: controller.isDarkMode.value
                              ? Colors.amber
                              : Colors.indigo,
                        ),
                        value: controller.isDarkMode.value,
                        onChanged: controller.toggleTheme,
                      )),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Text(
                      'Profile',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.indigo,
                          ),
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.person, color: Colors.indigo),
                    title: const Text('Username'),
                    subtitle: const Text('Capstone User'),
                    trailing: const Icon(Icons.edit, color: Colors.grey),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.email, color: Colors.indigo),
                    title: const Text('Email'),
                    subtitle: const Text('user@example.com'),
                    trailing: const Icon(Icons.edit, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
