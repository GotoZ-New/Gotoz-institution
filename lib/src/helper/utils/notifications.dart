// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// import 'package:geolocator/geolocator.dart';

// class CustomNotification {
//   late FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin;

//   Future showNotificationWithoutSound(Position position) async {
//     print(position.toString());
//     var androidPlatformChannelSpecifics = new AndroidNotificationDetails(
//         '1', 'location-bg',
//         playSound: false, importance: Importance.max, priority: Priority.high);
//     var iOSPlatformChannelSpecifics = IOSFlutterLocalNotificationsPlugin();
//     // new IOSNotificationDetails(presentSound: false);
//     var platformChannelSpecifics = NotificationDetails(
//       android: androidPlatformChannelSpecifics,
//     );
//     await flutterLocalNotificationsPlugin.show(
//       0,
//       'Location fetched',
//       position.toString(),
//       platformChannelSpecifics,
//       payload: '',
//     );
//   }

//   CustomNotification() {
//     var initializationSettingsAndroid =
//         new AndroidInitializationSettings('@mipmap/ic_launcher');

//     var initializationSettings =
//         InitializationSettings(android: initializationSettingsAndroid);
//     flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
//     flutterLocalNotificationsPlugin.initialize(initializationSettings);
//   }
// }
