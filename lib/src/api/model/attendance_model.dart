// To parse this JSON data, do
//
//     final attendanceDataModel = attendanceDataModelFromMap(jsonString);

import 'dart:convert';

AttendanceDataModel attendanceDataModelFromMap(String str) =>
    AttendanceDataModel.fromMap(json.decode(str));

String attendanceDataModelToMap(AttendanceDataModel data) =>
    json.encode(data.toMap());

class AttendanceDataModel {
  AttendanceDataModel({
    required this.success,
    required this.message,
    required this.records,
  });

  bool success;
  String message;
  Records records;

  factory AttendanceDataModel.fromMap(Map<String, dynamic> json) =>
      AttendanceDataModel(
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
    required this.studentId,
    required this.studentName,
    required this.classNumber,
    required this.address,
    required this.parentsNumber,
    required this.emergencyNumber,
    required this.bloodGroup,
    required this.isImage,
    required this.imageFilename,
    required this.qrImage,
    required this.qrFilename,
    required this.isAllocated,
    required this.createdAt,
    required this.updatedAt,
    required this.createdBy,
    required this.isDelete,
    required this.isActive,
    required this.scanTiming,
  });

  int id;
  String institutionId;
  String studentId;
  String studentName;
  String classNumber;
  String address;
  String parentsNumber;
  String emergencyNumber;
  String bloodGroup;
  bool isImage;
  String? imageFilename;
  bool qrImage;
  String? qrFilename;
  bool isAllocated;
  DateTime createdAt;
  DateTime updatedAt;
  int createdBy;
  bool isDelete;
  bool isActive;
  DateTime scanTiming;

  factory Records.fromMap(Map<String, dynamic> json) => Records(
        id: json["id"],
        institutionId: json["institution_id"],
        studentId: json["student_id"],
        studentName: json["student_name"],
        classNumber: json["class_number"],
        address: json["address"],
        parentsNumber: json["parents_number"],
        emergencyNumber: json["emergency_number"],
        bloodGroup: json["blood_group"],
        isImage: json["is_image"],
        imageFilename: json["image_filename"] ?? "",
        qrImage: json["qr_image"],
        qrFilename: json["qr_filename"] == null ? null : json["qr_filename"],
        isAllocated: json["is_allocated"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        createdBy: json["created_by"],
        isDelete: json["is_delete"],
        isActive: json["is_active"],
        scanTiming: DateTime.parse(json["scan_timing"]),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "institution_id": institutionId,
        "student_id": studentId,
        "student_name": studentName,
        "class_number": classNumber,
        "address": address,
        "parents_number": parentsNumber,
        "emergency_number": emergencyNumber,
        "blood_group": bloodGroup,
        "is_image": isImage,
        "image_filename": imageFilename,
        "qr_image": qrImage,
        "qr_filename": qrFilename,
        "is_allocated": isAllocated,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "created_by": createdBy,
        "is_delete": isDelete,
        "is_active": isActive,
        "scan_timing": scanTiming.toIso8601String(),
      };
}
