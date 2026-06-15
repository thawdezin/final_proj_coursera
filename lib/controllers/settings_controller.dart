import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/storage_service.dart';
import 'auth_controller.dart';

class SettingsController extends GetxController {
  final isDarkMode = false.obs;
  final StorageService _storage = StorageService();

  @override
  void onInit() {
    super.onInit();
    isDarkMode.value = _storage.isDarkMode;
  }

  void toggleTheme(bool value) async {
    isDarkMode.value = value;
    await _storage.setDarkMode(value);
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }

  void logout() {
    Get.find<AuthController>().logout();
  }
}
