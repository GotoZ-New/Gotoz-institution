import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';

import '../../api/repo/location/location_repo.dart';
import '../../constants/colors.dart';
import '../../helper/utils/toast_message.dart';

class BackgroundServiceProvider extends ChangeNotifier {
  late StreamSubscription<Position> positionStream;
  Future<Position> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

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
        'Location permissions are permanently denied, we cannot request permissions.',
      );
    }
    Position currentPosition = await Geolocator.getCurrentPosition();
    return currentPosition;
  }

  void listenLocation() async {
    try {
      getCurrentLocation();
      // positionStream = Geolocator.getPositionStream(
      //         intervalDuration: const Duration(seconds: 30))
      //     .listen((Position position) async {
      //   Map params = {
      //     "lat_long": [
      //       position.latitude.toString(),
      //       position.longitude.toString(),
      //     ]
      //   };
      //   try {
      //     var loc = await LocationRepository().updateLocation(params);
      //     toastMessage(
      //         params.toString() +
      //             loc.statusCode.toString() +
      //             loc.body.toString(),
      //         CustomColor.errorStatusColor,
      //         CustomColor.buttonBackground);
      //   } catch (e) {
      //     print(e.toString());
      //     toastMessage(
      //         e.toString(), CustomColor.redColor, CustomColor.buttonBackground);
      //   }
      // });
      positionStream =
          Geolocator.getPositionStream(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.high,
              distanceFilter: 10, // minimum distance (in meters) before update
              timeLimit: Duration(seconds: 30), // time interval
            ),
          ).listen((Position position) async {
            Map params = {
              "lat_long": [
                position.latitude.toString(),
                position.longitude.toString(),
              ],
            };
            try {
              var loc = await LocationRepository().updateLocation(params);
              toastMessage(
                params.toString() +
                    loc.statusCode.toString() +
                    loc.body.toString(),
                CustomColor.errorStatusColor,
                CustomColor.buttonBackground,
              );
            } catch (e) {
              print(e.toString());
              toastMessage(
                e.toString(),
                CustomColor.redColor,
                CustomColor.buttonBackground,
              );
            }
          });
    } catch (e) {
      print(e.toString());
    }
  }
}
