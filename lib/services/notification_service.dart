import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  NotificationService._();

  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> initialise() async {
    const settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
    );
    await _plugin.initialize(settings);
    await _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  static Future<void> showIncomingSos(String memberName) {
    return _plugin.show(
      DateTime.now().millisecondsSinceEpoch.remainder(1 << 31),
      'SOS received',
      '$memberName sent an SOS request. Open VaariSarthi now.',
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'incoming_sos',
          'Incoming SOS alerts',
          channelDescription: 'Urgent alerts received from group members',
          importance: Importance.max,
          priority: Priority.high,
        ),
      ),
    );
  }
}
