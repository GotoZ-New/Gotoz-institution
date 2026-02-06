import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../cloud/firebase_helper.dart';
import '../../cloud/model/bus_detail_model.dart';

class TrackProvider extends ChangeNotifier {
  BusDetailModel busDetailModel =
      BusDetailModel(driverName: "", studentDetail: []);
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
  List stopCounts = [];
  FlutterSecureStorage secureStorage = const FlutterSecureStorage();
  String collectionID = "";
  String documentID = "";
  String? insitutionId;
  String? busID;
  insID() async {
    var collectionID = await secureStorage.read(key: "institution_id");
    var documentID = await secureStorage.read(key: "bus_id");
  }

  changeRouteStatus(bool value) {
    isRouteReversed = value;
    notifyListeners();
  }

  changeCamera() {
    controller.getZoomLevel();
    controller.animateCamera(
      CameraUpdate.newLatLng(
        const LatLng(56.1725505, 10.1850512),
      ),
    );
  }

  getStudentsDetails() async {
    isStudentsLoad = true;
    notifyListeners();

    busDetailModel = await FireBaseHelper().getBusDetails();
    isStudentsLoad = false;
    notifyListeners();
  }

  getStudentsDetailsList() async {
    busDetailModel = await FireBaseHelper().getBusDetails();
    isStudentsLoad = false;
    notifyListeners();
  }

  getRouteDetails(BuildContext context) async {
    isRouteLoad = true;
    notifyListeners();
    stopDetailModel = await FireBaseHelper().routeLoad(context);
    stopId = await FireBaseHelper().getNextLocation();
    await getCompletedStopList();

    stopDetailModel;
    isRouteLoad = false;

    notifyListeners();
  }

  getDriverDetails(BuildContext context) async {
    isStatusLoad = true;
    notifyListeners();

    insitutionId = await secureStorage.read(key: "institution_id");
    var token = await secureStorage.read(key: "access_token");

    busID = await secureStorage.read(key: "bus_id");

    busDetailModel = await FireBaseHelper().getDriverInfo();
    stopDetailModel = await FireBaseHelper().routeLoad(context);
    FirebaseFirestore.instance
        .collection(insitutionId!)
        .doc('bus_${busID!.toString()}')
        .snapshots()
        .listen((event) {
      try {
        var nextStopID = event["next_stop_id"].toString();

        if (nextStopID == "null") {
          stopId = null;
          nextStopLocationName = null;
          nextStopLocationAddress = null;
          nextStopLocationStudentCount = null;
          notifyListeners();
        } else {
          stopId = nextStopID;
          if (stopId != null) {
            for (int i = 0; i < stopDetailModel.length; i++) {
              if (stopDetailModel[i].stopId == stopId) {
                nextStopLocationName = stopDetailModel[i].stopName;
                nextStopLocationAddress = stopDetailModel[i].address;
                nextStopLocationStudentCount = stopDetailModel[i].studentCount;
              }
            }
            notifyListeners();
          }
        }
      } catch (e) {
        if (e.toString() ==
            "Bad state: field does not exist within the DocumentSnapshotPlatform") {
          try {
            var nextStopID = event["start_location_id"].toString();

            stopId = nextStopID;
            if (stopId != null) {
              for (int i = 0; i < stopDetailModel.length; i++) {
                if (stopDetailModel[i].stopId == stopId) {
                  nextStopLocationName = stopDetailModel[i].stopName;
                  nextStopLocationAddress = stopDetailModel[i].address;
                  nextStopLocationStudentCount =
                      stopDetailModel[i].studentCount;
                }
              }
              notifyListeners();
            }
          } catch (e) {}
        } else {}
      }
    });
    // stopId = await FireBaseHelper().getNextLocation();

    isStatusLoad = false;
    notifyListeners();
  }

  getCompletedStopList() {
    stopCounts.clear();
    for (int i = 0; i < stopDetailModel.length; i++) {
      if (stopDetailModel[i].stopId == stopId.toString()) {
        break;
      } else {
        stopCounts.add(int.parse(stopDetailModel[i].stopId));
      }
    }
  }
}
