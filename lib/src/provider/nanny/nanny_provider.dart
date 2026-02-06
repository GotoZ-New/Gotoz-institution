import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:permission_handler/permission_handler.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../api/model/geolocation_model.dart';
import '../../api/model/location_check_model.dart';
import '../../api/model/nanny_profile_model.dart';
import '../../api/model/student_bus_model.dart';
import '../../api/repo/auth/auth_repo.dart';
import '../../api/repo/location/location_repo.dart';
import '../../cloud/firebase_helper.dart';
import '../../constants/colors.dart';
import '../../constants/local_storage_constant.dart';
import '../../helper/utils/dialog.dart';
import '../../helper/utils/loader_dialog.dart';
import '../../helper/utils/location_helper.dart';
import '../../helper/utils/navigation.dart';
import '../../helper/utils/toast_message.dart';
import '../../screens/common_screen/onboarding_screen/onboarding_screen.dart';
import '../../screens/nanny_screen/home_screen/scan_id_button.dart';
import '../../widgets/custom_widgets/dialog/start_slider_dialog.dart';
import '../track/track_service_provider.dart';

class NannyProvider extends ChangeNotifier {
  // BackgroundServiceHelper backgroundServiceHelper = BackgroundServiceHelper();
  FlutterSecureStorage storage = const FlutterSecureStorage();
  FireBaseHelper helper = FireBaseHelper();
  TrackServiceProvider trackServiceProvider = TrackServiceProvider();

  bool isLoading = false;
  NannyProfileModel? nannyModel;
  String? driverName;
  bool isSlideToStart = false;
  bool isNextStopAPIRequest = false;
  bool noNextLocation = false;

  late String vehicleNumber;
  int updateCount = 0;
  bool updateStatus = true;
  bool oneTimeHit = true;
  String? driverImageUrl;
  StudentBusInOutModel? studentbusInOutModel;
  bool isLoad = true;
  bool isDone = false;
  List<GeolocationModel> geolocationModel = [];

  void cancelStatus() {
    if (isSlideToStart) {
      isSlideToStart = true;
    } else {
      isSlideToStart = false;
    }
    notifyListeners();
  }

  slideToEnd(BuildContext context) async {
    await updateStopSliderStatus(context);

    // notifyListeners();
  }

  startLocation() {
    if (Platform.isIOS) {
      Timer.periodic(const Duration(seconds: 2), (timer) {
        if (isSlideToStart) {
          placeCrossOrCheck();
        }
      });
      Timer.periodic(const Duration(seconds: 30), (timer) {
        if (isSlideToStart) {
          updateLocation();
        }
      });
    }
  }

  updateLocation() async {
    Position pos = await trackServiceProvider.getCurrentPosition();

    try {
      Map params = {
        "lat_long": [
          pos.latitude.toString(),
          pos.longitude.toString(),
        ]
      };
      await LocationRepository().updateLocation(params);
    } catch (e) {
      print(e.toString());
    }
  }

  placeCrossOrCheck() async {
    LocationCheckCrossModel? latLng = await getNextStopLocation();
    if (latLng != null) {
      if (latLng.latLng != null &&
          isNextStopAPIRequest == false &&
          latLng.isNextStop == true) {
        noNextLocation = false;
        isNextStopAPIRequest = true;
        // notifyListeners();
        Position pos = await trackServiceProvider.getCurrentPosition();
        var distance =
            LocationHelper.distanceBetweenTwoPoints(pos, latLng.latLng!);

        var count = 0;

        // oneTimeHit = true;
        // if(oneTimeHit ){
        if (distance <= 250) {
          if (oneTimeHit) {
            Map params = {};
            params["stop_id"] = latLng.locationId;
            oneTimeHit = false;
            notifyListeners();
            await LocationRepository().nextLocation(params);

            oneTimeHit = true;
            notifyListeners();
          }
        }

        // }
      } else if (latLng.isNextStop == false) {
        noNextLocation = true;
        // notifyListeners();
      } else {
        isNextStopAPIRequest = false;
        // notifyListeners();
      }
    }
  }

  distanceBetweenTwoLat() {
    double distanceInMeters = Geolocator.distanceBetween(
        11.1061261, 77.3496421, 11.1061544, 77.3496783);

//  11.1061261
// I/LONG1   (24914): 77.3496421
// I/LAT2    (24914): 11.1061544
// I/LONG2   (24914): 77.3496783
// D/Distance M1(24914): 5.043794631958008
    return distanceInMeters;
  }

  getNextStopLocation() async {
    var id = await storage.read(key: "institution_id");
    var busId = await storage.read(key: "bus_id");
    dynamic stopId;
    LocationCheckCrossModel? locationCheckCrossModel;
    dynamic lat;
    dynamic longitude;
    var querySnapshot = await FirebaseFirestore.instance
        .collection(id!)
        .doc('bus_$busId')
        .get()
        .then((DocumentSnapshot) {
      try {
        lat = DocumentSnapshot["next_stop_lat_long"][0].toString();
        longitude = DocumentSnapshot["next_stop_lat_long"][1].toString();
        stopId = DocumentSnapshot["next_stop_id"];

        if (stopId == "null") {
          locationCheckCrossModel =
              LocationCheckCrossModel(const LatLng(0.0, 0.0), 0, false);
        } else {
          locationCheckCrossModel = LocationCheckCrossModel(
              LatLng(double.parse(lat), double.parse(longitude)),
              stopId!,
              true);
        }
        // locationCheckCrossModel = stopId == "null"
        //     ? LocationCheckCrossModel(LatLng(0.0, 0.0), 0, false)
        // : LocationCheckCrossModel(
        //     LatLng(double.parse(lat), double.parse(longitude)),
        //     stopId!,
        //     true);
      } catch (e) {
        if (e.toString() ==
            "Bad state: field does not exist within the DocumentSnapshotPlatform") {
          lat = DocumentSnapshot["start_location"][0].toString();
          longitude = DocumentSnapshot["start_location"][1].toString();
          stopId = DocumentSnapshot["start_location_id"];

          locationCheckCrossModel = LocationCheckCrossModel(
              LatLng(double.parse(lat), double.parse(longitude)),
              stopId!,
              true);
        } else {}
      }
    });
    return locationCheckCrossModel;
  }

  startTrip(BuildContext mainContext) async {
    if (Platform.isIOS) {
      var geoLocator = Geolocator.checkPermission();

      var isGps = await gpsEnabledOrNot(mainContext);

      if (isGps) {
        updateStartSliderStatus(mainContext);
      } else {
        WakelockPlus.disable();
        isSlideToStart = false;
      }
      notifyListeners();
    } else {
      var permission = await Permission.locationAlways.isGranted;

      if (permission) {
        var geoLocator = Geolocator.checkPermission();

        var isGps = await gpsEnabledOrNot(mainContext);
        if (isGps) {
          updateStartSliderStatus(mainContext);
        } else {
          WakelockPlus.disable();
          isSlideToStart = false;
        }
      } else {
        WakelockPlus.disable();
        isSlideToStart = false;
        // if (Platform.isAndroid) {
        permissionDeniedDialogAllowAlways(mainContext);
        // } else {
        //
        // }
      }
      notifyListeners();
    }
  }

  getNannyDetails({required BuildContext context}) async {
    var res = await AuthRepository().getNannyDetailsApi();

    if (res.statusCode == 200) {
      var data = jsonDecode(res.body.toString());
      nannyModel = NannyProfileModel.fromMap(data);

      storage.write(
          key: "bus_id", value: nannyModel!.records[0].busId.toString());
      if (nannyModel!.records[0].isAllocated == false) {
        await storage.write(key: "is_allocated", value: "false");
      } else {
        var status = await changeStatus();
        driverImageUrl = await driverImage();
        if (status.toString() == "OFFLINE" ||
            status.toString() == "MORNING_TRIP_COMPLETE" ||
            status.toString() == "TRIP_COMPLETED") {
          isSlideToStart = false;
          WakelockPlus.disable();
        } else {
          isSlideToStart = true;
          startLocation();
          WakelockPlus.enable();
        }

        await storage.write(key: "is_allocated", value: "true");

        var id = await storage.read(key: "institution_id");
        await getDriverDetails(id!, nannyModel!.records[0].busId.toString());
      }
    } else {
      if (res.statusCode == 111) {
        nannyModel =
            NannyProfileModel(success: false, message: "", records: []);
      } else if (res.statusCode == 403) {
        nannyModel =
            NannyProfileModel(success: false, message: "", records: []);
        await storage.deleteAll();
        replacementScreen(context, const OnboardingScreen());
        toastMessage("Session expired. Please log in",
            CustomColor.errorStatusColor, CustomColor.buttonBackground);
      }
    }
    notifyListeners();
  }

  changeStatus() async {
    var status = await helper.getBusStatus();

    return status;
  }

  driverImage() async {
    var status = await helper.getDriverImage();

    return status;
  }

  getDriverDetails(String institutionId, String busId) async {
    try {
      var querySnapshot = await FirebaseFirestore.instance
          .collection(institutionId)
          .doc('bus_$busId')
          .get()
          .then((DocumentSnapshot) {
        driverName = DocumentSnapshot["driver_name"].toString();
        vehicleNumber = DocumentSnapshot["vehicle_number"].toString();
      });
    } catch (e) {}
    notifyListeners();
  }

  gpsEnabledOrNot(BuildContext context) async {
    bool isGPSEnabled = false;
    try {
      var getCurrentLocation = await trackServiceProvider.getCurrentLocation();
      // startLocation();
      // listenCurrentLocation();
      // checkLocationCrossedNot();

      isGPSEnabled = true;
    } catch (e) {
      if (e.toString() == "GPS disabled") {
        gpsDisabledDialog(context);
        isGPSEnabled = false;
      }
    }
    return isGPSEnabled;
  }

  updateStartSliderStatus(BuildContext context) async {
    loaderDialog(context);
    var status = await changeStatus();
    Map params = {};

    params["bus_status"] = status;

    var response = await LocationRepository().sliderUpdate(params);

    Navigator.pop(context);
    if (response.statusCode == 200) {
      if (Platform.isAndroid) {
        isSlideToStart = true;

        start();
      } else {
        WakelockPlus.enable();
        isSlideToStart = true;
        startLocation();
      }
    } else {
      errorToastMessage("Need to be scanned by gate-keeper");
      isSlideToStart = false;
    }
    notifyListeners();
  }

  updateStopSliderStatus(BuildContext context) async {
    var status = await changeStatus();
    Map params = {};

    params["bus_status"] = status;
    WakelockPlus.disable();
    var response = await LocationRepository().sliderUpdate(params);

    if (response.statusCode == 200) {
      if (Platform.isAndroid) {
        stop();
        isSlideToStart = false;
      } else {
        isSlideToStart = false;
      }
    } else {
      if (response.statusCode == 400) {
        var responseEncode = jsonDecode(response.body.toString());
        //
        if (responseEncode["detail"]["message"] ==
            "Some students are still inside the bus") {
          viewListDialog(context);
          isSlideToStart = true;
        } else {
          errorToastMessage("Need to be scanned by gate-keeper");
          isSlideToStart = true;
        }
      }
    }
    notifyListeners();
  }

  getAllStopDetails(collectionId, busId) async {
    geolocationModel.clear();

    await FirebaseFirestore.instance
        .collection(collectionId)
        .doc('bus_$busId')
        .get()
        .then((DocumentSnapshot) {
      // bool isReversed=DocumentSnapshot["reversed"];
      bool isReversed = DocumentSnapshot["reversed"];
      //
      List stopList = DocumentSnapshot["route_details"]["stop_details"];
      var stopDetailsList = isReversed ? stopList.reversed.toList() : stopList;
      for (int i = 0; i < stopDetailsList.length; i++) {
        geolocationModel.add(GeolocationModel(
            id: stopDetailsList[i]["stop_id"],
            latitude: double.parse(stopDetailsList[i]["lat_long"][0]),
            longitude: double.parse(stopDetailsList[i]["lat_long"][1]),
            isTracked: false,
            isEntered: false,
            isExisted: false));
      }
    });
  }

  start() async {
    var institutionId =
        await storage.read(key: LocalStorageConstant.institutionId);
    var busId = await storage.read(key: "bus_id");
    var accessToken = await storage.read(key: "access_token");
    await getAllStopDetails(institutionId, busId);

    List<Map<String, dynamic>> serializedList = geolocationModel
        .map((e) => {'lat': e.latitude, 'lng': e.longitude, 'id': e.id})
        .toList();

    const methodChannnel = "com.gotoz";
    Map<String, dynamic> arguments = {
      "bus_id": busId!,
      "institution_id": institutionId!,
      "access_token": accessToken!,
      "geolocationList": serializedList
    };

    var methodChannel = const MethodChannel(
      methodChannnel,
    );

    try {
      await methodChannel.invokeMethod('startLocation', arguments);
    } catch (e) {
      print(e.toString());
    }
  }

  stop() async {
    const methodChannnel = "com.gotoz";
    var methodChannel = const MethodChannel(
      methodChannnel,
    );

    try {
      await methodChannel.invokeMethod('stopLocation');
    } catch (e) {}
  }

  studentBusinBusOutStatus(String status) async {
    print("123");
    try {
      isLoad = true;
      notifyListeners();
      //  var res = await AuthRepository().getBusInOutDetails();
      //
      //
      var token = await storage.read(key: "access_token");
      var id = await storage.read(key: "institution_id");
      var busId = await storage.read(key: "bus_id");

      var res = await http.get(
          Uri.parse(
              "https://api.gotoz.app/api/v1/nanny/tracking/scan-status/$id/$busId?status=$status"),
          headers: {
            'accept': 'application/json',
            'Authorization': 'Bearer $token'
          });

      print(res.body);

      if (res.statusCode == 200) {
        studentbusInOutModel =
            StudentBusInOutModel.fromJson(jsonDecode(res.body));
        isLoad = false;
        isDone = false;
      } else {
        isLoad = false;
        isDone = true;
      }
    } catch (e) {
      isLoad = false;
      notifyListeners();
    }
    notifyListeners();
  }
}
