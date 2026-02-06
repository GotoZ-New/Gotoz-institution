import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class TrackServiceProvider extends ChangeNotifier {
  late LocationPermission permission;
  bool serviceEnabled = false;
  StreamSubscription<Position>? updatePositionStream;
  StreamSubscription<Position>? currentPositionStream;
  Set<Marker> markerData = {};
  getGPSStatus() async {
    serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (serviceEnabled) {
      return true;
    } else {
      return false;
    }
  }

  getCurrentLocation() async {
    var permission = await checkPermission();
    if (permission == true) {
      try {
        return await Geolocator.getCurrentPosition();
      } catch (e) {
        print("ERR");
        print(e.toString());
        if (e.toString() == "The location service on the device is disabled.") {
          return Future.error("GPS disabled");
        }
      }
    }
  }

  checkPermission() async {
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }
    return true;
  }

  getCurrentPosition() async {
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    return position;
  }
}
