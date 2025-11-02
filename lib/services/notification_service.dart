import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();
    await _plugin.initialize(const InitializationSettings(android: android, iOS: ios));
  }

  static Future<void> showBookingNotification(String title, String body) async {
    const androidDetails = AndroidNotificationDetails('booking_channel', 'Bookings', importance: Importance.max, priority: Priority.high);
    const iosDetails = DarwinNotificationDetails();
    await _plugin.show(0, title, body, const NotificationDetails(android: androidDetails, iOS: iosDetails));
  }
}
