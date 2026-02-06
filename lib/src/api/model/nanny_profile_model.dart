// To parse this JSON data, do
//
//     final nannyProfileModel = nannyProfileModelFromMap(jsonString);

import 'dart:convert';

NannyProfileModel nannyProfileModelFromMap(String str) =>
    NannyProfileModel.fromMap(json.decode(str));

String nannyProfileModelToMap(NannyProfileModel data) =>
    json.encode(data.toMap());

class NannyProfileModel {
  NannyProfileModel({
    required this.success,
    required this.message,
    required this.records,
  });

  bool success;
  String message;
  List<Record> records;

  factory NannyProfileModel.fromMap(Map<String, dynamic> json) =>
      NannyProfileModel(
        success: json["success"],
        message: json["message"],
        records:
            List<Record>.from(json["records"].map((x) => Record.fromMap(x))),
      );

  Map<String, dynamic> toMap() => {
        "success": success,
        "message": message,
        "records": List<dynamic>.from(records.map((x) => x.toMap())),
      };
}

class Record {
  Record({
    required this.busId,
    required this.busNumber,
    required this.vehicleNumber,
    required this.id,
    required this.nannyName,
    required this.employeeId,
    required this.phoneNumber,
    required this.isImage,
    required this.imageFilename,
    required this.isAllocated,
    required this.deviceId,
    required this.deviceToken,
    required this.driverId,
    required this.driverName,
    required this.studentId,
    required this.routeId,
  });

  int? busId;
  String? busNumber;
  String? vehicleNumber;
  int id;
  String nannyName;
  String employeeId;
  String phoneNumber;
  bool isImage;
  dynamic imageFilename;
  bool isAllocated;
  String deviceId;
  String? deviceToken;
  int? driverId;
  String? driverName;
  List<int>? studentId;
  int? routeId;

  factory Record.fromMap(Map<String, dynamic> json) => Record(
        busId: json["bus_id"],
        busNumber: json["bus_number"],
        vehicleNumber: json["vehicle_number"],
        id: json["id"],
        nannyName: json["nanny_name"],
        employeeId: json["employee_id"],
        phoneNumber: json["phone_number"],
        isImage: json["is_image"],
        imageFilename: json["image_filename"],
        isAllocated: json["is_allocated"],
        deviceId: json["device_id"],
        deviceToken: json["device_token"],
        driverId: json["driver_id"],
        driverName: json["driver_name"],
        studentId: json["student_id"] == null
            ? null
            : List<int>.from(json["student_id"].map((x) => x)),
        routeId: json["route_id"],
      );

  Map<String, dynamic> toMap() => {
        "bus_id": busId,
        "bus_number": busNumber,
        "vehicle_number": vehicleNumber,
        "id": id,
        "nanny_name": nannyName,
        "employee_id": employeeId,
        "phone_number": phoneNumber,
        "is_image": isImage,
        "image_filename": imageFilename,
        "is_allocated": isAllocated,
        "device_id": deviceId,
        "device_token": deviceToken,
        "driver_id": driverId,
        "driver_name": driverName,
        // "student_id": List<dynamic>.from(studentId.map((x) => x)),
        "route_id": routeId,
      };
}
