import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class NotificationService extends GetxService {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  final _initialized = false.obs;
  final _box = GetStorage();

  final isPushEnabled = true.obs;
  final isSoundEnabled = true.obs;
  final isVibrationEnabled = true.obs;

  bool get isInitialized => _initialized.value;

  Future<void> init() async {
    isPushEnabled.value = _box.read('notif_push') ?? true;
    isSoundEnabled.value = _box.read('notif_sound') ?? true;
    isVibrationEnabled.value = _box.read('notif_vibration') ?? true;

    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _plugin.initialize(
      settings,
      onDidReceiveNotificationResponse: _onNotificationTap,
    );

    final iOSPlugin =
        _plugin.resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>();
    await iOSPlugin?.requestPermissions(
      alert: true,
      badge: true,
      sound: true,
    );

    _initialized.value = true;
  }

  void _onNotificationTap(NotificationResponse response) {
    Get.snackbar('Notification', 'You tapped: ${response.payload}');
  }

  void togglePush(bool value) {
    isPushEnabled.value = value;
    _box.write('notif_push', value);
  }

  void toggleSound(bool value) {
    isSoundEnabled.value = value;
    _box.write('notif_sound', value);
  }

  void toggleVibration(bool value) {
    isVibrationEnabled.value = value;
    _box.write('notif_vibration', value);
  }

  Future<void> showNotification({
    int id = 0,
    String? title,
    String? body,
    String? payload,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'capstone_channel',
      'Capstone Notifications',
      channelDescription: 'Notifications from Capstone App',
      importance: Importance.high,
      priority: Priority.high,
      showWhen: true,
    );
    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );
    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _plugin.show(
      id,
      title ?? 'Capstone App',
      body ?? 'This is a test notification',
      details,
      payload: payload,
    );
  }

  Future<void> showTestNotification() async {
    await showNotification(
      id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title: 'Test Notification',
      body: 'Congratulations! Your notification system is working correctly!',
      payload: 'test_notification',
    );
  }
}
