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
import '../../constants/api_url.dart';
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
  FlutterSecureStorage storage = const FlutterSecureStorage();
  FireBaseHelper helper = FireBaseHelper();
  TrackServiceProvider trackServiceProvider = TrackServiceProvider();

  bool isLoading = false;
  NannyProfileModel? nannyModel;
  String? driverName;
  bool isSlideToStart = false;
  bool isNextStopAPIRequest = false;
  bool noNextLocation = false;

  String vehicleNumber = '';
  int updateCount = 0;
  bool updateStatus = true;
  bool oneTimeHit = true;
  String? driverImageUrl;
  StudentBusInOutModel? studentbusInOutModel;
  bool isLoad = true;
  bool isDone = false;
  List<GeolocationModel> geolocationModel = [];

  Timer? _placeCrossTimer;
  Timer? _updateLocationTimer;

  void _cancelTimers() {
    _placeCrossTimer?.cancel();
    _placeCrossTimer = null;
    _updateLocationTimer?.cancel();
    _updateLocationTimer = null;
  }

  void cancelStatus() {
    isSlideToStart = false;
    _cancelTimers();
    notifyListeners();
  }

  Future<void> slideToEnd(BuildContext context) async {
    await updateStopSliderStatus(context);
  }

  void startLocation() {
    if (Platform.isIOS) {
      _cancelTimers();
      _placeCrossTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
        if (isSlideToStart) {
          placeCrossOrCheck();
        }
      });
      _updateLocationTimer = Timer.periodic(const Duration(seconds: 30), (
        timer,
      ) {
        if (isSlideToStart) {
          updateLocation();
        }
      });
    }
  }

  Future<void> updateLocation() async {
    Position pos = await trackServiceProvider.getCurrentPosition();

    try {
      Map params = {
        "lat_long": [pos.latitude.toString(), pos.longitude.toString()],
      };
      await LocationRepository().updateLocation(params);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> placeCrossOrCheck() async {
    LocationCheckCrossModel? latLng = await getNextStopLocation();
    if (latLng != null) {
      if (latLng.latLng != null &&
          isNextStopAPIRequest == false &&
          latLng.isNextStop == true) {
        noNextLocation = false;
        isNextStopAPIRequest = true;
        Position pos = await trackServiceProvider.getCurrentPosition();
        var distance = LocationHelper.distanceBetweenTwoPoints(
          pos,
          latLng.latLng!,
        );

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
      } else if (latLng.isNextStop == false) {
        noNextLocation = true;
      } else {
        isNextStopAPIRequest = false;
      }
    }
  }

  Future<LocationCheckCrossModel?> getNextStopLocation() async {
    var id = await storage.read(key: "institution_id");
    var busId = await storage.read(key: "bus_id");
    dynamic stopId;
    LocationCheckCrossModel? locationCheckCrossModel;
    dynamic lat;
    dynamic longitude;
    await FirebaseFirestore.instance.collection(id!).doc('bus_$busId').get().then((
      DocumentSnapshot,
    ) {
      try {
        lat = DocumentSnapshot["next_stop_lat_long"][0].toString();
        longitude = DocumentSnapshot["next_stop_lat_long"][1].toString();
        stopId = DocumentSnapshot["next_stop_id"];

        if (stopId == "null") {
          locationCheckCrossModel = LocationCheckCrossModel(
            const LatLng(0.0, 0.0),
            0,
            false,
          );
        } else {
          locationCheckCrossModel = LocationCheckCrossModel(
            LatLng(double.parse(lat), double.parse(longitude)),
            stopId!,
            true,
          );
        }
      } catch (e) {
        if (e.toString() ==
            "Bad state: field does not exist within the DocumentSnapshotPlatform") {
          lat = DocumentSnapshot["start_location"][0].toString();
          longitude = DocumentSnapshot["start_location"][1].toString();
          stopId = DocumentSnapshot["start_location_id"];

          locationCheckCrossModel = LocationCheckCrossModel(
            LatLng(double.parse(lat), double.parse(longitude)),
            stopId!,
            true,
          );
        } else {}
      }
    });
    return locationCheckCrossModel;
  }

  Future<void> startTrip(BuildContext mainContext) async {
    if (Platform.isIOS) {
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
        permissionDeniedDialogAllowAlways(mainContext);
      }
      notifyListeners();
    }
  }

  Future<void> getNannyDetails({required BuildContext context}) async {
    var res = await AuthRepository().getNannyDetailsApi();

    if (res.statusCode == 200) {
      var data = jsonDecode(res.body.toString());
      nannyModel = NannyProfileModel.fromMap(data);

      storage.write(
        key: "bus_id",
        value: nannyModel!.records[0].busId.toString(),
      );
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
        nannyModel = NannyProfileModel(
          success: false,
          message: "",
          records: [],
        );
      } else if (res.statusCode == 403) {
        nannyModel = NannyProfileModel(
          success: false,
          message: "",
          records: [],
        );
        await storage.deleteAll();
        replacementScreen(context, const OnboardingScreen());
        toastMessage(
          "Session expired. Please log in",
          CustomColor.errorStatusColor,
          CustomColor.buttonBackground,
        );
      }
    }
    notifyListeners();
  }

  Future<dynamic> changeStatus() async {
    var status = await helper.getBusStatus();

    return status;
  }

  Future<dynamic> driverImage() async {
    var status = await helper.getDriverImage();

    return status;
  }

  Future<void> getDriverDetails(String institutionId, String busId) async {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection(institutionId)
          .doc('bus_$busId')
          .get();

      if (snapshot.exists) {
        debugPrint('--- Driver Details ---');
        debugPrint('Driver Name: ${snapshot.get('driver_name')}');
        debugPrint('Vehicle Number: ${snapshot.get('vehicle_number')}');

        // If you still want to store them
        driverName = snapshot.get('driver_name').toString();
        vehicleNumber = snapshot.get('vehicle_number').toString();
      } else {
        debugPrint('Document does not exist');
      }
      // await FirebaseFirestore.instance
      //     .collection(institutionId)
      //     .doc('bus_$busId')
      //     .get()
      //     .then((snapshot) {
      //       driverName = snapshot["driver_name"].toString();
      //       vehicleNumber = snapshot["vehicle_number"].toString();
      //     });
    } catch (e) {
      debugPrint('getDriverDetails error: ${e.toString()}');
    }
    notifyListeners();
  }

  Future<bool> gpsEnabledOrNot(BuildContext context) async {
    bool isGPSEnabled = false;
    try {
      await trackServiceProvider.getCurrentLocation();

      isGPSEnabled = true;
    } catch (e) {
      if (e.toString() == "GPS disabled") {
        gpsDisabledDialog(context);
        isGPSEnabled = false;
      }
    }
    return isGPSEnabled;
  }

  Future<void> updateStartSliderStatus(BuildContext context) async {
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

  Future<void> updateStopSliderStatus(BuildContext context) async {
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
        _cancelTimers();
      }
    } else {
      if (response.statusCode == 400) {
        var responseEncode = jsonDecode(response.body.toString());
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

  Future<void> getAllStopDetails(dynamic collectionId, dynamic busId) async {
    geolocationModel.clear();

    await FirebaseFirestore.instance
        .collection(collectionId)
        .doc('bus_$busId')
        .get()
        .then((DocumentSnapshot) {
          bool isReversed = DocumentSnapshot["reversed"];
          List stopList = DocumentSnapshot["route_details"]["stop_details"];
          var stopDetailsList = isReversed
              ? stopList.reversed.toList()
              : stopList;
          for (int i = 0; i < stopDetailsList.length; i++) {
            geolocationModel.add(
              GeolocationModel(
                id: stopDetailsList[i]["stop_id"],
                latitude: double.parse(stopDetailsList[i]["lat_long"][0]),
                longitude: double.parse(stopDetailsList[i]["lat_long"][1]),
                isTracked: false,
                isEntered: false,
                isExisted: false,
              ),
            );
          }
        });
  }

  Future<void> start() async {
    var institutionId = await storage.read(
      key: LocalStorageConstant.institutionId,
    );
    var busId = await storage.read(key: "bus_id");
    var accessToken = await storage.read(key: "access_token");
    await getAllStopDetails(institutionId, busId);

    List<Map<String, dynamic>> serializedList = geolocationModel
        .map((e) => {'lat': e.latitude, 'lng': e.longitude, 'id': e.id})
        .toList();

    const methodChannelName = "com.gotoz";
    Map<String, dynamic> arguments = {
      "bus_id": busId!,
      "institution_id": institutionId!,
      "access_token": accessToken!,
      "geolocationList": serializedList,
    };

    var methodChannel = const MethodChannel(methodChannelName);

    try {
      await methodChannel.invokeMethod('startLocation', arguments);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> stop() async {
    const methodChannelName = "com.gotoz";
    var methodChannel = const MethodChannel(methodChannelName);

    try {
      await methodChannel.invokeMethod('stopLocation');
    } catch (e) {
      debugPrint('stop error: ${e.toString()}');
    }
  }

  Future<void> studentBusinBusOutStatus(String status) async {
    try {
      isLoad = true;
      notifyListeners();

      var token = await storage.read(key: "access_token");
      var id = await storage.read(key: "institution_id");
      var busId = await storage.read(key: "bus_id");

      var res = await http.get(
        Uri.parse("${APIUrl.busInOutUrl}$id/$busId?status=$status"),
        headers: {
          'accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (res.statusCode == 200) {
        studentbusInOutModel = StudentBusInOutModel.fromJson(
          jsonDecode(res.body),
        );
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
