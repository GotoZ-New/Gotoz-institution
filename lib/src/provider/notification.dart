import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationProvider extends ChangeNotifier {
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  //initilize

  Future initialize() async {
    FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
        FlutterLocalNotificationsPlugin();

    AndroidInitializationSettings androidInitializationSettings =
        const AndroidInitializationSettings("ic_launcher");

    final InitializationSettings initializationSettings =
        InitializationSettings(android: androidInitializationSettings);

    await flutterLocalNotificationsPlugin.initialize(settings: initializationSettings);
  }

  //Instant Notifications
  Future instantNofitication() async {
    var android = const AndroidNotificationDetails(
      "gotoz",
      "gotoz",
      playSound: true,
      importance: Importance.max,
    );

    var platform = NotificationDetails(android: android);

    await _flutterLocalNotificationsPlugin.show(
      id: 0,
      title: "Demo Image notification",
      body: "Tap to do something",
      notificationDetails: platform,
      payload: "Welcome to demo app",
    );

    // await _flutterLocalNotificationsPlugin.show(
    //   0,
    //   "Demo instant notification",
    //   "Tap to do something",
    //   platform,
    //   payload: "Welcome to demo app",
    // );
  }

  //Image notification
  Future imageNotification() async {
    var bigPicture = const BigPictureStyleInformation(
      DrawableResourceAndroidBitmap("ic_launcher"),
      largeIcon: DrawableResourceAndroidBitmap("ic_launcher"),
      contentTitle: "Demo image notification",
      summaryText: "This is some text",
      htmlFormatContent: true,
      htmlFormatContentTitle: true,
    );

    var android = AndroidNotificationDetails(
      "id",
      "channel",
      styleInformation: bigPicture,
    );

    var platform = NotificationDetails(android: android);

    await _flutterLocalNotificationsPlugin.show(
      id: 0,
      title: "Demo Image notification",
      body: "Tap to do something",
      notificationDetails: platform,
      payload: "Welcome to demo app",
    );

    // await _flutterLocalNotificationsPlugin.show(
    //     0, "Demo Image notification", "Tap to do something", platform,
    //     payload: "Welcome to demo app");
  }

  //Cancel notification

  Future cancelNotification() async {
    await _flutterLocalNotificationsPlugin.cancelAll();
  }
}
