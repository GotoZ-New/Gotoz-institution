import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import 'navigation.dart';

class CameraPermission {
  Future<void> requestCameraPermission(
      BuildContext context, Widget nextScreen) async {
    final cameraStatus = await Permission.camera.isGranted;
    bool isCameraOn = cameraStatus == ServiceStatus.enabled;

    final status = await Permission.camera.request();

    if (status == PermissionStatus.granted) {
      navigationToScreen(context, nextScreen);
    } else if (status == PermissionStatus.denied) {
      print("Permission Denied");
    } else if (status == PermissionStatus.permanentlyDenied) {
      openAppSettings();
    }
  }
}
