import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';

import '../provider/nanny/track_provider.dart';
import 'model/bus_detail_model.dart';

class FireBaseHelper {
  static FirebaseFirestore firestore = FirebaseFirestore.instance;
  static CollectionReference institution = firestore.collection('INS001');
  FlutterSecureStorage secureStorage = const FlutterSecureStorage();
  updateBusDetails(bool busStatus, busId) async {
    DocumentReference documentReferencer = institution.doc("bus_$busId");

    Map<String, dynamic> data = <String, dynamic>{
      "bus_status": busStatus ? "Bus started" : "Trip completed"
    };

    await documentReferencer
        .update(data)
        .whenComplete(() => print("Notes item added to the database"))
        .catchError((e) => print(e));
  }

  getDriverInfo() async {
    var collectionID = await secureStorage.read(key: "institution_id");
    var documentID = await secureStorage.read(key: "bus_id");
    BusDetailModel busDetailModel =
        BusDetailModel(driverName: "", studentDetail: []);
    try {
      var querySnapshot = await FirebaseFirestore.instance
          .collection(collectionID!)
          .doc("bus_" + documentID!)
          .get()
          .then((DocumentSnapshot) {
        var driverName = DocumentSnapshot["driver_name"].toString();

        busDetailModel =
            BusDetailModel(driverName: driverName, studentDetail: []);
        return busDetailModel;
      });
    } catch (e) {
      busDetailModel = BusDetailModel(driverName: "", studentDetail: []);
      return busDetailModel;
    }
    return busDetailModel;
  }

  getDriverImage() async {
    var collectionID = await secureStorage.read(key: "institution_id");
    var documentID = await secureStorage.read(key: "bus_id");
    var imageName = "";
    try {
      var querySnapshot = await FirebaseFirestore.instance
          .collection(collectionID!)
          .doc("bus_" + documentID!)
          .get()
          .then((DocumentSnapshot) {
        imageName = DocumentSnapshot["driver_image"].toString();

        return imageName;
      });
    } catch (e) {
      return imageName;
    }
    return imageName;
  }

  getNextLocation() async {
    var collectionID = await secureStorage.read(key: "institution_id");
    var documentID = await secureStorage.read(key: "bus_id");
    var nextStop = "";
    try {
      var querySnapshot = await FirebaseFirestore.instance
          .collection(collectionID!)
          .doc("bus_" + documentID!)
          .get()
          .then((DocumentSnapshot) {
        try {
          nextStop = DocumentSnapshot["next_stop_id"].toString();
        } catch (e) {
          nextStop = DocumentSnapshot["start_location_id"].toString();
        }
      });
    } catch (e) {}
    return nextStop;
  }

  getBusDetails() async {
    var collectionID = await secureStorage.read(key: "institution_id");
    var documentID = await secureStorage.read(key: "bus_id");
    BusDetailModel busDetailModel =
        BusDetailModel(driverName: "", studentDetail: []);
    try {
      var querySnapshot = await FirebaseFirestore.instance
          .collection(collectionID!)
          .doc("bus_" + documentID!)
          .get()
          .then((DocumentSnapshot) async {
        List studentDetails = DocumentSnapshot["student_details"];
        var driverName = DocumentSnapshot["driver_name"].toString();

        List<StudentDetailModel> studentDetailModel = [];
        for (int i = 0; i < studentDetails.length; i++) {
          var ph = await getStudentPhoneNumber(
              studentDetails[i]["id"], collectionID);
          var imageUrl =
              await getStudentImageUrl(studentDetails[i]["id"], collectionID);
          if (imageUrl == "null") {}

          studentDetailModel.add(StudentDetailModel(
              studentId: studentDetails[i]["student_id"],
              studentName: studentDetails[i]["student_name"],
              stopId: studentDetails[i]["stop_name"].toString(),
              phoneNumber: ph,
              imageUrl: imageUrl));
        }

        busDetailModel = BusDetailModel(
            driverName: driverName, studentDetail: studentDetailModel);

        return busDetailModel;
      });
    } catch (e) {
      busDetailModel = BusDetailModel(driverName: "", studentDetail: []);
      return busDetailModel;
    }
    return busDetailModel;
  }

  getStudentPhoneNumber(studentId, institutionId) async {
    String parentNumber = "";
    try {
      await FirebaseFirestore.instance
          .collection(institutionId)
          .doc("student_collection")
          .collection("student")
          .doc("student_" + studentId.toString())
          .get()
          .then((value) {
        parentNumber = value["parent_number"].toString();
      });
    } catch (e) {
      print(e.toString());
    }
    return parentNumber;
  }

  getStudentImageUrl(studentId, institutionId) async {
    String imageURL = "";
    try {
      await FirebaseFirestore.instance
          .collection(institutionId)
          .doc("student_collection")
          .collection("student")
          .doc("student_" + studentId.toString())
          .get()
          .then((value) {
        imageURL = value["image_filename"].toString();
      });
    } catch (e) {
      print(e.toString());
    }
    return imageURL;
  }

  routeLoad(BuildContext context) async {
    List<StopDetailModel> stopDetailModel = [];
    var collectionID = await secureStorage.read(key: "institution_id");
    var documentID = await secureStorage.read(key: "bus_id");

    try {
      var querySnapshot = await FirebaseFirestore.instance
          .collection(collectionID!)
          .doc("bus_" + documentID!)
          .get()
          .then((DocumentSnapshot) async {
        Map routeDetails = DocumentSnapshot["route_details"];
        var driverName = DocumentSnapshot["driver_name"].toString();

        var isReversed = DocumentSnapshot["reversed"];

        await context.read<TrackProvider>().changeRouteStatus(isReversed);
        List stopDetails = routeDetails["stop_details"];

        try {
          for (int i = 0; i < stopDetails.length; i++) {
            stopDetailModel.add(StopDetailModel(
                address: stopDetails[i]["stop_address"].toString(),
                latLng: GeoPoint(double.parse(stopDetails[i]["lat_long"][0]),
                    double.parse(stopDetails[i]["lat_long"][1])),
                stopId: stopDetails[i]["stop_id"].toString(),
                stopName: stopDetails[i]["stop_name"],
                studentCount: stopDetails[i]["no_of_students"].toString()));
          }
        } catch (e) {
          print(e.toString());
        }

        return stopDetailModel;
      });
    } catch (e) {
      return stopDetailModel;
    }
    return stopDetailModel;
  }

  updateLiveLocation(GeoPoint point) async {
    DocumentReference documentReferencer = institution.doc("bus_details");

    Map<String, dynamic> data = <String, dynamic>{
      "live_location": [
        point.latitude.toString(),
        point.longitude.toString(),
      ],
    };

    await documentReferencer
        .update(data)
        .whenComplete(() => print("Added to the database"))
        .catchError((e) => print(e));
  }

  readDatafromFirebase() {}

  Future<String> getBusStatus() async {
    var collectionID = await secureStorage.read(key: "institution_id");
    var documentID = await secureStorage.read(key: "bus_id");
    var busStatus = "";

    try {
      var querySnapshot = await FirebaseFirestore.instance
          .collection(collectionID!)
          .doc("bus_" + documentID!)
          .get()
          .then((DocumentSnapshot) {
        busStatus = DocumentSnapshot["bus_status"].toString();

        return busStatus;
      });
    } catch (e) {
      print(e.toString());
      return busStatus;
    }
    return busStatus;
  }

  getStudentDetails(collectionID, documentID) async {
    var history;
    try {
      var querySnapshot = await FirebaseFirestore.instance
          .collection(collectionID)
          .doc("student_collection")
          .collection("student")
          .doc("student_" + documentID.toString())
          .get()
          .then((DocumentSnapshot) {
        history = DocumentSnapshot["history"];
      });
    } catch (e) {
      print(e.toString());
      history = [];
    }
    return history;
  }

  // getStudentVerification() async {
  //   var collectionID = await secureStorage.read(key: "institution_id");
  //   var documentID = await secureStorage.read(key: "bus_id");

  //
  //
  //   try {
  //     var querySnapshot = await FirebaseFirestore.instance
  //         .collection(collectionID!)
  //         .doc("student_collection")
  //         .collection("student")
  //         .doc("student_10")
  //         .get()
  //         .then((DocumentSnapshot) {
  //       var timeStamp =
  //           DocumentSnapshot["history"][DocumentSnapshot["history"].length - 1];

  //       var date = DateTime.fromMillisecondsSinceEpoch(timeStamp * 1000);
  //
  //     });
  //   } catch (e) {
  //
  //
  //   }
  // }

}
