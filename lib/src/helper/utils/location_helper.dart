import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationHelper {
  // static late LocationSettings locationSettings;
  // static setLocationSettings() {
  //   print("Loc");
  //   if (defaultTargetPlatform == TargetPlatform.android) {
  //     locationSettings = AndroidSettings(
  //         accuracy: LocationAccuracy.high,
  //         distanceFilter: 1,
  //         forceLocationManager: true,
  //         intervalDuration: const Duration(seconds: 10),
  //         foregroundNotificationConfig: const ForegroundNotificationConfig(
  //           notificationText: "Gotoz",
  //           notificationTitle: "Running in Background",
  //           enableWakeLock: true,
  //         ));
  //   } else if (defaultTargetPlatform == TargetPlatform.iOS ||
  //       defaultTargetPlatform == TargetPlatform.macOS) {
  //     locationSettings = AppleSettings(
  //       accuracy: LocationAccuracy.bestForNavigation,
  //       activityType: ActivityType.fitness,
  //       distanceFilter: 1,
  //       pauseLocationUpdatesAutomatically: true,
  //       showBackgroundLocationIndicator: false,
  //     );
  //   } else {
  //     locationSettings = LocationSettings(
  //       accuracy: LocationAccuracy.high,
  //       distanceFilter: 1,
  //     );
  //   }

  //   return locationSettings;
  // }

  getGPSStatus() async {
    bool servicestatus = await Geolocator.isLocationServiceEnabled();

    if (servicestatus) {
      return true;
    } else {
      return false;
    }
  }

  static distanceBetweenTwoPoints(
      Position currentLocation, LatLng nextLocation) {
    double distanceInMeters = Geolocator.distanceBetween(
        currentLocation.latitude,
        currentLocation.longitude,
        nextLocation.latitude,
        nextLocation.longitude);
    return distanceInMeters;
  }
}
// 11.1061465
// I/LONG1   (23282): 77.3496727
// I/LAT2    (23282): 11.1061495
// I/LONG2   (23282): 77.3496751