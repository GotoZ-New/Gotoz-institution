import 'dart:convert';

NannyModel nannyModelFromMap(String str) =>
    NannyModel.fromMap(json.decode(str));

String nannyModelToMap(NannyModel data) => json.encode(data.toMap());

class NannyModel {
  NannyModel({
    required this.records,
  });

  List<Record> records;

  factory NannyModel.fromMap(Map<String, dynamic> json) => NannyModel(
        records:
            List<Record>.from(json["records"].map((x) => Record.fromMap(x))),
      );

  Map<String, dynamic> toMap() => {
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
    required this.isAllocated,
    required this.deviceId,
    required this.deviceToken,
    required this.driverId,
    required this.driverName,
  });

  int? busId;
  String? busNumber;
  String? vehicleNumber;
  int id;
  String nannyName;
  bool isAllocated;
  String deviceId;
  String deviceToken;
  int? driverId;
  String? driverName;

  factory Record.fromMap(Map<String, dynamic> json) => Record(
        busId: json["bus_id"] ?? null,
        busNumber: json["bus_number"] ?? null,
        vehicleNumber: json["vehicle_number"] ?? null,
        id: json["id"],
        nannyName: json["nanny_name"],
        isAllocated: json["is_allocated"],
        deviceId: json["device_id"],
        deviceToken: json["device_token"],
        driverId: json["driver_id"] ?? null,
        driverName: json["driver_name"] ?? null,
      );

  Map<String, dynamic> toMap() => {
        "bus_id": busId,
        "bus_number": busNumber,
        "vehicle_number": vehicleNumber,
        "id": id,
        "nanny_name": nannyName,
        "is_allocated": isAllocated,
        "device_id": deviceId,
        "device_token": deviceToken,
        "driver_id": driverId,
        "driver_name": driverName,
      };
}
