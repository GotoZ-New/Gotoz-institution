// To parse this JSON data, do
//
//     final nannyNotificationModel = nannyNotificationModelFromMap(jsonString);

import 'dart:convert';

NannyNotificationModel nannyNotificationModelFromMap(String str) =>
    NannyNotificationModel.fromMap(json.decode(str));

String nannyNotificationModelToMap(NannyNotificationModel data) =>
    json.encode(data.toMap());

class NannyNotificationModel {
  NannyNotificationModel({
    required this.success,
    required this.message,
    required this.records,
  });

  bool success;
  String message;
  Records records;

  factory NannyNotificationModel.fromMap(Map<String, dynamic> json) =>
      NannyNotificationModel(
        success: json["success"],
        message: json["message"],
        records: Records.fromMap(json["records"]),
      );

  Map<String, dynamic> toMap() => {
        "success": success,
        "message": message,
        "records": records.toMap(),
      };
}

class Records {
  Records({
    required this.id,
    required this.institutionId,
    required this.employeeId,
    required this.nannyName,
    required this.role,
    required this.phoneNumber,
    required this.bloodGroup,
    required this.isImage,
    required this.imageFilename,
    required this.qrImage,
    required this.qrFilename,
    required this.isAllocated,
    required this.createdAt,
    required this.updatedAt,
    required this.createdBy,
    required this.updatedBy,
    required this.isDelete,
    required this.isActive,
    required this.scanTiming,
  });

  int id;
  String institutionId;
  String employeeId;
  String nannyName;
  String role;
  String phoneNumber;
  String bloodGroup;
  bool isImage;
  dynamic imageFilename;
  bool qrImage;
  String qrFilename;
  bool isAllocated;
  DateTime createdAt;
  DateTime updatedAt;
  int createdBy;
  dynamic updatedBy;
  bool isDelete;
  bool isActive;
  DateTime scanTiming;

  factory Records.fromMap(Map<String, dynamic> json) => Records(
        id: json["id"],
        institutionId: json["institution_id"],
        employeeId: json["employee_id"],
        nannyName: json["nanny_name"],
        role: json["role"],
        phoneNumber: json["phone_number"],
        bloodGroup: json["blood_group"],
        isImage: json["is_image"],
        imageFilename: json["image_filename"],
        qrImage: json["qr_image"],
        qrFilename: json["qr_filename"],
        isAllocated: json["is_allocated"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        createdBy: json["created_by"],
        updatedBy: json["updated_by"],
        isDelete: json["is_delete"],
        isActive: json["is_active"],
        scanTiming: DateTime.parse(json["scan_timing"]),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "institution_id": institutionId,
        "employee_id": employeeId,
        "nanny_name": nannyName,
        "role": role,
        "phone_number": phoneNumber,
        "blood_group": bloodGroup,
        "is_image": isImage,
        "image_filename": imageFilename,
        "qr_image": qrImage,
        "qr_filename": qrFilename,
        "is_allocated": isAllocated,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "created_by": createdBy,
        "updated_by": updatedBy,
        "is_delete": isDelete,
        "is_active": isActive,
        "scan_timing": scanTiming.toIso8601String(),
      };
}
