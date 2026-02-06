import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';

class DeviceInfo {
  static const deviceIdChannel = "com.fidr.deviceid";
  var methodChannel = const MethodChannel(deviceIdChannel);

  Future<String> getAndroidDeviceId() async {
    try {
      var data = await methodChannel.invokeMethod('getDeviceId');

      return data;
    } on PlatformException catch (e) {
      return "Failed to Invoke: '${e.message}'.";
    }
  }

  getDeviceId() async {
    var deviceInfo = DeviceInfoPlugin();
    if (Platform.isIOS) {
      var iosDeviceInfo = await deviceInfo.iosInfo;
      return iosDeviceInfo.identifierForVendor;
    } else if (Platform.isAndroid) {
      return getAndroidDeviceId();
    }
  }

  getDeviceToken() async {
    RemoteMessage? initialMessage =
        await FirebaseMessaging.instance.getInitialMessage();

    final fcmToken = await FirebaseMessaging.instance.getToken();
    return fcmToken;
  }
}
