import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings();
    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );
    await _plugin.initialize(settings);
  }

  static Future<void> showDeleteNotification(String spellName) async {
    const androidDetails = AndroidNotificationDetails(
      'delete_channel',
      'Delete Notifications',
      channelDescription: 'Notifikasi ketika spell favorite dihapus',
      importance: Importance.high,
      priority: Priority.high,
    );
    const details = NotificationDetails(android: androidDetails);
    await _plugin.show(
      0,
      'Delete notification',
      'You deleted $spellName from your fav list!',
      details,
    );
  }
}
