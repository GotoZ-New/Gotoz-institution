import 'package:cloud_firestore/cloud_firestore.dart';

class BusDetailModel {
  final String driverName;
  final List<StudentDetailModel> studentDetail;

  BusDetailModel({required this.driverName, required this.studentDetail});
}

class StudentDetailModel {
  String studentId;
  String studentName;
  String stopId;
  String phoneNumber;
  String? imageUrl;

  StudentDetailModel(
      {required this.studentId,
      required this.studentName,
      required this.stopId,
      required this.phoneNumber,
      required this.imageUrl});
}

class RouteDetailModel {
  final String routeName;
  final List<StopDetailModel> stopDetail;

  RouteDetailModel({required this.routeName, required this.stopDetail});
}

class StopDetailModel {
  final GeoPoint latLng;
  final String address;
  final String stopId;
  final String stopName;
  final String studentCount;

  StopDetailModel(
      {required this.latLng,
      required this.address,
      required this.stopId,
      required this.stopName,
      required this.studentCount});
}
