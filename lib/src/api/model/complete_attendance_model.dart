import 'dart:convert';

CompleteAttendanceModel completeAttendanceModelFromMap(String str) =>
    CompleteAttendanceModel.fromMap(json.decode(str));

String completeAttendanceModelToMap(CompleteAttendanceModel data) =>
    json.encode(data.toMap());

class CompleteAttendanceModel {
  CompleteAttendanceModel({
    required this.success,
    required this.message,
    required this.records,
  });

  bool success;
  String message;
  List<Record> records;

  factory CompleteAttendanceModel.fromMap(Map<String, dynamic> json) =>
      CompleteAttendanceModel(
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
    required this.studentId,
    required this.studentName,
    required this.classNumber,
    required this.dateOfBirth,
    required this.address,
    required this.parentsNumber,
    required this.parentsEmail,
    required this.emergencyNumber,
    required this.bloodGroup,
    required this.nationality,
    required this.gender,
    required this.isImage,
    required this.imageFilename,
    required this.qrImage,
    required this.qrFilename,
    required this.isAllocated,
    required this.classAttendance,
    required this.createdAt,
    required this.updatedAt,
    required this.createdBy,
    required this.updatedBy,
    required this.isDelete,
    required this.isActive,
  });

  int id;
  String institutionId;
  String studentId;
  String studentName;
  String classNumber;
  dynamic dateOfBirth;
  String address;
  String parentsNumber;
  dynamic parentsEmail;
  String emergencyNumber;
  String bloodGroup;
  dynamic nationality;
  dynamic gender;
  bool isImage;
  String? imageFilename;
  bool qrImage;
  String? qrFilename;
  bool isAllocated;
  String? classAttendance;
  DateTime createdAt;
  DateTime updatedAt;
  int createdBy;
  int? updatedBy;
  bool isDelete;
  bool isActive;

  factory Record.fromMap(Map<String, dynamic> json) => Record(
        id: json["id"],
        institutionId: json["institution_id"],
        studentId: json["student_id"],
        studentName: json["student_name"],
        classNumber: json["class_number"],
        dateOfBirth: json["date_of_birth"],
        address: json["address"],
        parentsNumber: json["parents_number"],
        parentsEmail: json["parents_email"],
        emergencyNumber: json["emergency_number"],
        bloodGroup: json["blood_group"],
        nationality: json["nationality"],
        gender: json["gender"],
        isImage: json["is_image"],
        imageFilename:
            json["image_filename"] == null ? null : json["image_filename"],
        qrImage: json["qr_image"],
        qrFilename: json["qr_filename"] == null ? null : json["qr_filename"],
        isAllocated: json["is_allocated"],
        classAttendance: json["class_attendance"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        createdBy: json["created_by"],
        updatedBy: json["updated_by"] == null ? null : json["updated_by"],
        isDelete: json["is_delete"],
        isActive: json["is_active"],
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "institution_id": institutionId,
        "student_id": studentId,
        "student_name": studentName,
        "class_number": classNumber,
        "date_of_birth": dateOfBirth,
        "address": address,
        "parents_number": parentsNumber,
        "parents_email": parentsEmail,
        "emergency_number": emergencyNumber,
        "blood_group": bloodGroup,
        "nationality": nationality,
        "gender": gender,
        "is_image": isImage,
        "image_filename": imageFilename == null ? null : imageFilename,
        "qr_image": qrImage,
        "qr_filename": qrFilename,
        "is_allocated": isAllocated,
        "class_attendance": classAttendance,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "created_by": createdBy,
        "updated_by": updatedBy == null ? null : updatedBy,
        "is_delete": isDelete,
        "is_active": isActive,
      };
}
