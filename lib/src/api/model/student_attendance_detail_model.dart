import 'dart:convert';

StudentAttendanceDetailModel studentAttendanceDetailModelFromMap(String str) =>
    StudentAttendanceDetailModel.fromMap(json.decode(str));

String studentAttendanceDetailModelToMap(StudentAttendanceDetailModel data) =>
    json.encode(data.toMap());

class StudentAttendanceDetailModel {
  StudentAttendanceDetailModel({
    required this.success,
    required this.message,
    required this.records,
  });

  bool success;
  String message;
  List<Record> records;

  factory StudentAttendanceDetailModel.fromMap(Map<String, dynamic> json) =>
      StudentAttendanceDetailModel(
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
    required this.classId,
    required this.numberOfPresent,
    required this.numberOfAbsent,
    required this.createdAt,
    required this.updatedAt,
    required this.isDelete,
    required this.isActive,
  });

  int id;
  String institutionId;
  int classId;
  List<NumberOfSent> numberOfPresent;
  List<NumberOfSent> numberOfAbsent;
  DateTime createdAt;
  DateTime updatedAt;
  bool isDelete;
  bool isActive;

  factory Record.fromMap(Map<String, dynamic> json) => Record(
        id: json["id"],
        institutionId: json["institution_id"],
        classId: json["class_id"],
        numberOfPresent: List<NumberOfSent>.from(
            json["number_of_present"].map((x) => NumberOfSent.fromMap(x))),
        numberOfAbsent: List<NumberOfSent>.from(
            json["number_of_absent"].map((x) => NumberOfSent.fromMap(x))),
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        isDelete: json["is_delete"],
        isActive: json["is_active"],
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "institution_id": institutionId,
        "class_id": classId,
        "number_of_present":
            List<dynamic>.from(numberOfPresent.map((x) => x.toMap())),
        "number_of_absent":
            List<dynamic>.from(numberOfAbsent.map((x) => x.toMap())),
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "is_delete": isDelete,
        "is_active": isActive,
      };
}

class NumberOfSent {
  NumberOfSent({
    required this.id,
    required this.studentName,
    required this.imageFilename,
  });

  int id;
  String studentName;
  String? imageFilename;

  factory NumberOfSent.fromMap(Map<String, dynamic> json) => NumberOfSent(
        id: json["id"],
        studentName: json["student_name"],
        imageFilename: json["image_filename"] ?? null,
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "student_name": studentName,
        "image_filename": imageFilename,
      };
}
