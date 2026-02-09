import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../cloud/firebase_helper.dart';
import '../../cloud/model/bus_detail_model.dart';

class TrackProvider extends ChangeNotifier {
  BusDetailModel busDetailModel = BusDetailModel(
    driverName: "",
    studentDetail: [],
  );
  List<StopDetailModel> stopDetailModel = [];
  Set<Marker> markerData = {};
  bool isStudentsLoad = true;
  bool isRouteLoad = false;
  bool isStatusLoad = true;
  late GoogleMapController controller;
  bool isRouteReversed = false;
  LatLng nannyLocation = const LatLng(11.106282218365283, 77.34992917377639);
  String? nextStopLocationName;
  String? nextStopLocationAddress;
  String? nextStopLocationStudentCount;
  String? stopId;
  List<int> stopCounts = [];
  FlutterSecureStorage secureStorage = const FlutterSecureStorage();
  String? institutionId;
  String? busID;
  StreamSubscription<DocumentSnapshot>? _busSubscription;

  void changeRouteStatus(bool value) {
    isRouteReversed = value;
    notifyListeners();
  }

  Future<void> getStudentsDetails() async {
    isStudentsLoad = true;
    notifyListeners();

    busDetailModel = await FireBaseHelper().getBusDetails();
    isStudentsLoad = false;
    notifyListeners();
  }

  Future<void> getStudentsDetailsList() async {
    busDetailModel = await FireBaseHelper().getBusDetails();
    isStudentsLoad = false;
    notifyListeners();
  }

  Future<void> getRouteDetails(BuildContext context) async {
    isRouteLoad = true;
    notifyListeners();
    stopDetailModel = await FireBaseHelper().routeLoad(context);
    stopId = await FireBaseHelper().getNextLocation();
    getCompletedStopList();

    isRouteLoad = false;
    notifyListeners();
  }

  Future<void> getDriverDetails(BuildContext context) async {
    isStatusLoad = true;
    notifyListeners();

    institutionId = await secureStorage.read(key: "institution_id");
    busID = await secureStorage.read(key: "bus_id");

    busDetailModel = await FireBaseHelper().getDriverInfo();
    stopDetailModel = await FireBaseHelper().routeLoad(context);

    // Cancel any existing subscription before creating a new one
    await _busSubscription?.cancel();

    _busSubscription = FirebaseFirestore.instance
        .collection(institutionId!)
        .doc('bus_${busID!}')
        .snapshots()
        .listen((DocumentSnapshot event) {
          if (!event.exists) {
            debugPrint("Document does not exist");
            return;
          }

          final data = event.data() as Map<String, dynamic>?;
          if (data == null) return;

          debugPrint("Firestore Data: $data");

          // Prefer next_stop_id, fallback to start_location_id
          final nextStopID = data['next_stop_id'] ?? data['start_location_id'];

          if (nextStopID == null) {
            stopId = null;
            nextStopLocationName = null;
            nextStopLocationAddress = null;
            nextStopLocationStudentCount = null;
            notifyListeners();
            return;
          }

          stopId = nextStopID.toString();

          for (final stop in stopDetailModel) {
            if (stop.stopId == stopId) {
              nextStopLocationName = stop.stopName;
              nextStopLocationAddress = stop.address;
              nextStopLocationStudentCount = stop.studentCount;
              break;
            }
          }

          notifyListeners();
        });

    isStatusLoad = false;
    notifyListeners();
  }

  void getCompletedStopList() {
    stopCounts.clear();
    for (int i = 0; i < stopDetailModel.length; i++) {
      if (stopDetailModel[i].stopId == stopId.toString()) {
        break;
      } else {
        stopCounts.add(int.parse(stopDetailModel[i].stopId));
      }
    }
  }

  @override
  void dispose() {
    _busSubscription?.cancel();
    super.dispose();
  }
}
