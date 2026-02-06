
import 'package:flutter/material.dart';



class HomeProvider extends ChangeNotifier {
  // BackgroundServiceHelper backgroundServiceHelper = BackgroundServiceHelper();
  // FlutterSecureStorage storage = FlutterSecureStorage();
  // FireBaseHelper helper = FireBaseHelper();
  // TrackServiceProvider trackServiceProvider = TrackServiceProvider();

  // bool isLoading = false;
  // NannyProfileModel? nannyModel;
  // late String driverName;
  // bool isSlideToStart = false;
  // bool isNextStopAPIRequest = false;
  // bool noNextLocation = false;

  // late String vehicleNumber;
  // int updateCount = 0;
  // bool updateStatus = true;

  // String? driverImageUrl;

  // startTrip(BuildContext context) async {
  //   isSlideToStart = true;
  //   notifyListeners();
  // }

  // getCurrentStopId() async {
  //   var id = await storage.read(key: "institution_id");
  //   var busId = await storage.read(key: "bus_id");
  // }

  // startLocation() {
  //   Timer.periodic(Duration(seconds: 2), (timer) {
  //     if (isSlideToStart) {
  //       placeCrossOrCheck();
  //     }
  //   });
  //   Timer.periodic(Duration(seconds: 30), (timer) {
  //     if (isSlideToStart) {
  //       updateLocation();
  //     }
  //   });
  // }

  // placeCrossOrCheck() async {
  //   LocationCheckCrossModel? latLng = await getNextStopLocation();
  //   if (latLng!.latLng != null &&
  //       isNextStopAPIRequest == false &&
  //       latLng.isNextStop == true) {
  //     print(latLng.latLng!.latitude);
  //     print(latLng.latLng!.longitude);
  //     noNextLocation = false;
  //     isNextStopAPIRequest = true;
  //     notifyListeners();
  //     Position pos = await trackServiceProvider.getCurrentPosition();
  //     var distance =
  //         LocationHelper.distanceBetweenTwoPoints(pos, latLng.latLng!);
  //     print(distance);
  //     if (distance < 50) {
  //       Map params = Map();
  //       params["stop_id"] = latLng.locationId;
  //       var res = await LocationRepository().nextLocation(params);
  //       isNextStopAPIRequest = false;
  //       notifyListeners();

  //       print(res.statusCode);
  //       print(res.body);
  //     }
  //   } else {
  //     print("no next stop");
  //     noNextLocation = true;
  //     isNextStopAPIRequest = false;
  //   }
  //   notifyListeners();
  // }

  // updateLocation() async {
  //   Position pos = await trackServiceProvider.getCurrentPosition();

  //   try {
  //     Map params = {
  //       "lat_long": [
  //         pos.latitude.toString(),
  //         pos.longitude.toString(),
  //       ]
  //     };
  //     await LocationRepository().updateLocation(params);
  //   } catch (e) {
  //     print(e.toString());
  //   }
  // }

  // slideToStart(BuildContext context) async {
  //   bool isGPSEnabled = false;
  //   try {
  //     var getCurrentLocation = await trackServiceProvider.getCurrentLocation();
  //     startLocation();
  //     // listenCurrentLocation();
  //     // checkLocationCrossedNot();

  //     isGPSEnabled = true;
  //   } catch (e) {
  //     print(e.toString());
  //     if (e.toString() == "GPS disabled") {
  //       gpsDisabledDialog(context);
  //       isGPSEnabled = false;
  //     }
  //   }
  //   if (isGPSEnabled) {
  //     Wakelock.enable();
  //     isSlideToStart = true;
  // var status = await changeStatus();
  // Map params = Map();

  // params["bus_status"] = status;
  //     var response = await LocationRepository().sliderUpdate(params);
  //     print(response.statusCode);
  //     print(response.body);
  //     print(status);
  //   } else {
  //     isSlideToStart = false;
  //   }
  //   notifyListeners();
  // }

  // checkLocationCrossedNot() {
  //   trackServiceProvider.currentPositionStream =
  //       Geolocator.getPositionStream(intervalDuration: Duration(seconds: 10))
  //           .listen((Position position) async {
  //     LocationCheckCrossModel? latLng = await getNextStopLocation();
  //     print("WEEE");

  //     if (latLng != null) {
  //       print("LATLNG");
  //       print(latLng.latLng!.latitude);
  //       print(latLng.latLng!.longitude);
  //     }
  //     if (latLng != null &&
  //         isNextStopAPIRequest == false &&
  //         latLng.isNextStop) {
  //       noNextLocation = false;
  //       isNextStopAPIRequest = true;

  //       notifyListeners();
  //       var distance =
  //           LocationHelper.distanceBetweenTwoPoints(position, latLng.latLng!);
  //       print(distance);
  //       if (distance < 50) {
  //         Map params = Map();
  //         params["stop_id"] = latLng.locationId;
  //         var res = await LocationRepository().nextLocation(params);
  //         isNextStopAPIRequest = false;
  //         notifyListeners();

  //         print(res.statusCode);
  //         print(res.body);
  //       } else {
  //         isNextStopAPIRequest = false;
  //         notifyListeners();
  //       }
  //     } else if (latLng!.isNextStop == false) {
  //       print("NO NEXT STOP");
  //       noNextLocation = true;
  //     }
  //   });
  //   notifyListeners();
  // }

  // // listenCurrentLocation() async {
  // //   trackServiceProvider.updatePositionStream =
  // //       Geolocator.getPositionStream(intervalDuration: Duration(seconds: 45))
  // //           .listen((Position position) async {
  // // Map params = {
  // //   "lat_long": [
  // //     position.latitude.toString(),
  // //     position.longitude.toString(),
  // //   ]
  // // };
  // // try {
  // //   var loc = await LocationRepository().updateLocation(params);
  // //   print(loc.statusCode.toString());
  // //   // toastMessage(
  // //   //     params.toString() + loc.statusCode.toString() + loc.body.toString(),
  // //   //     CustomColor.errorStatusColor,
  // //   //     CustomColor.buttonBackground);
  // // } catch (e) {
  // //   print(e.toString());
  // //   // toastMessage(
  // //   //     e.toString(), CustomColor.redColor, CustomColor.buttonBackground);
  // // }
  // //   });
  // // }

  // stopCurrentLocationUpdate() async {
  //   if (trackServiceProvider.updatePositionStream != null) {
  //     trackServiceProvider.updatePositionStream!.cancel();
  //   }
  //   if (trackServiceProvider.currentPositionStream != null) {
  //     trackServiceProvider.currentPositionStream!.cancel();
  //   }
  // }

  // getNextStopLocation() async {
  //   var id = await storage.read(key: "institution_id");
  //   var busId = await storage.read(key: "bus_id");
  //   dynamic stopId;
  //   LocationCheckCrossModel? locationCheckCrossModel;
  //   dynamic lat;
  //   dynamic longitude;
  //   var querySnapshot = await FirebaseFirestore.instance
  //       .collection(id!)
  //       .doc('bus_${busId}')
  //       .get()
  //       .then((DocumentSnapshot) {
  //     try {
  //       print("Next LOC");
  //       lat = DocumentSnapshot["next_stop_lat_long"][0].toString();
  //       longitude = DocumentSnapshot["next_stop_lat_long"][1].toString();
  //       stopId = DocumentSnapshot["next_stop_id"];
  //       print(DocumentSnapshot["next_stop_id"]);
  //       if (stopId == "null") {
  //         print("NULL");
  //         locationCheckCrossModel =
  //             LocationCheckCrossModel(LatLng(0.0, 0.0), 0, false);
  //       } else {
  //         print("Loc");

  //         LocationCheckCrossModel(
  //             LatLng(double.parse(lat), double.parse(longitude)),
  //             stopId!,
  //             true);
  //       }
  //       // locationCheckCrossModel = stopId == "null"
  //       //     ? LocationCheckCrossModel(LatLng(0.0, 0.0), 0, false)
  //       // : LocationCheckCrossModel(
  //       //     LatLng(double.parse(lat), double.parse(longitude)),
  //       //     stopId!,
  //       //     true);
  //     } catch (e) {
  //       if (e.toString() ==
  //           "Bad state: field does not exist within the DocumentSnapshotPlatform") {
  //         print("Current LOC");

  //         lat = DocumentSnapshot["start_location"][0].toString();
  //         longitude = DocumentSnapshot["start_location"][1].toString();
  //         stopId = DocumentSnapshot["start_location_id"];

  //         locationCheckCrossModel = LocationCheckCrossModel(
  //             LatLng(double.parse(lat), double.parse(longitude)),
  //             stopId!,
  //             true);
  //       } else {
  //         print(e.toString());
  //       }
  //     }
  //   });
  //   return locationCheckCrossModel;
  // }

  // void cancelStatus() {
  // if (isSlideToStart) {
  //   isSlideToStart = true;
  // } else {
  //   isSlideToStart = false;
  // }
  // notifyListeners();
  // }

  // getDriverDetails(String institutionId, String busId) async {
  //   try {
  //     var querySnapshot = await FirebaseFirestore.instance
  //         .collection(institutionId)
  //         .doc('bus_${busId}')
  //         .get()
  //         .then((DocumentSnapshot) {
  //       driverName = DocumentSnapshot["driver_name"].toString();
  //       vehicleNumber = DocumentSnapshot["vehicle_number"].toString();

  //       print(driverName);
  //     });
  //   } catch (e) {}
  // }

  // changeStatus() async {
  //   var status = await helper.getBusStatus();

  //   return status;
  // }

  // driverImage() async {
  //   var status = await helper.getDriverImage();
  //   print(status);
  //   return status;
  // }

  // slideToEnd() async {
  //   isSlideToStart = false;
  //   stopCurrentLocationUpdate();
  //   Wakelock.disable();
  //   var status = await changeStatus();
  //   Map params = Map();
  //   params["bus_status"] = status;
  //   var response = await LocationRepository().sliderUpdate(params);
  //   if (response.statusCode == 200) {}

  //   notifyListeners();
  // }

  // getNannyDetails({bool? isRefresh, required BuildContext context}) async {
  //   var res = await AuthRepository().getNannyDetailsApi();

  //   print(res.statusCode);
  //   print(res.body);

  //   if (res.statusCode == 200) {
  //     var data = jsonDecode(res.body.toString());
  //     nannyModel = NannyProfileModel.fromMap(data);

  //     storage.write(
  //         key: "bus_id", value: nannyModel!.records[0].busId.toString());
  //     if (nannyModel!.records[0].isAllocated == false) {
  //       await storage.write(key: "is_allocated", value: "false");
  //     } else {
  //       var status = await changeStatus();
  //       driverImageUrl = await driverImage();
  //       if (status.toString() == "OFFLINE" ||
  //           status.toString() == "MORNING_TRIP_COMPLETE" ||
  //           status.toString() == "TRIP_COMPLETED") {
  //         isSlideToStart = false;
  //         Wakelock.disable();
  //       } else {
  //         isSlideToStart = true;
  //         Wakelock.enable();
  //       }

  //       await storage.write(key: "is_allocated", value: "true");

  //       var id = await storage.read(key: "institution_id");
  //       await getDriverDetails(id!, nannyModel!.records[0].busId.toString());
  //       if (isRefresh != null && isRefresh == true && context != null) {
  //         replacementScreen(context, NannyHomeScreen());
  //       }
  //     }
  //   } else {
  //     if (res.statusCode == 111) {
  //       nannyModel =
  //           NannyProfileModel(success: false, message: "", records: []);
  //     } else if (res.statusCode == 403) {
  //       nannyModel =
  //           NannyProfileModel(success: false, message: "", records: []);
  //       await storage.deleteAll();
  //       replacementScreen(context, OnboardingScreen());
  //       toastMessage("Session expired. Please log in",
  //           CustomColor.errorStatusColor, CustomColor.buttonBackground);
  //     }
  //   }
  //   notifyListeners();
  // }

}
