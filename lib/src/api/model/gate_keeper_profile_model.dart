import 'dart:convert';

GateKeeperProfileModel gateKeeperProfileModelFromMap(String str) =>
    GateKeeperProfileModel.fromMap(json.decode(str));

String gateKeeperProfileModelToMap(GateKeeperProfileModel data) =>
    json.encode(data.toMap());

class GateKeeperProfileModel {
  GateKeeperProfileModel({
    required this.success,
    required this.message,
    required this.records,
  });

  bool success;
  String message;
  List<Record> records;

  factory GateKeeperProfileModel.fromMap(Map<String, dynamic> json) =>
      GateKeeperProfileModel(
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
    required this.id,
    required this.institutionId,
    required this.employeeId,
    required this.gateKeeperName,
    required this.role,
    required this.phoneNumber,
    required this.bloodGroup,
    required this.isImage,
    required this.imageFilename,
    required this.qrImage,
    required this.qrFilename,
    required this.deviceId,
    required this.deviceToken,
    required this.isAllocated,
    required this.createdAt,
    required this.updatedAt,
    required this.createdBy,
    required this.updatedBy,
    required this.isDelete,
    required this.isActive,
  });

  int id;
  String institutionId;
  String employeeId;
  String gateKeeperName;
  String role;
  String phoneNumber;
  String bloodGroup;
  bool isImage;
  dynamic imageFilename;
  bool qrImage;
  String qrFilename;
  String deviceId;
  String deviceToken;
  bool isAllocated;
  DateTime createdAt;
  DateTime updatedAt;
  int createdBy;
  dynamic updatedBy;
  bool isDelete;
  bool isActive;

  factory Record.fromMap(Map<String, dynamic> json) => Record(
        id: json["id"],
        institutionId: json["institution_id"],
        employeeId: json["employee_id"],
        gateKeeperName: json["gate_keeper_name"],
        role: json["role"],
        phoneNumber: json["phone_number"],
        bloodGroup: json["blood_group"],
        isImage: json["is_image"],
        imageFilename: json["image_filename"],
        qrImage: json["qr_image"],
        qrFilename: json["qr_filename"],
        deviceId: json["device_id"],
        deviceToken: json["device_token"],
        isAllocated: json["is_allocated"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        createdBy: json["created_by"],
        updatedBy: json["updated_by"],
        isDelete: json["is_delete"],
        isActive: json["is_active"],
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "institution_id": institutionId,
        "employee_id": employeeId,
        "gate_keeper_name": gateKeeperName,
        "role": role,
        "phone_number": phoneNumber,
        "blood_group": bloodGroup,
        "is_image": isImage,
        "image_filename": imageFilename,
        "qr_image": qrImage,
        "qr_filename": qrFilename,
        "device_id": deviceId,
        "device_token": deviceToken,
        "is_allocated": isAllocated,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "created_by": createdBy,
        "updated_by": updatedBy,
        "is_delete": isDelete,
        "is_active": isActive,
      };
}
