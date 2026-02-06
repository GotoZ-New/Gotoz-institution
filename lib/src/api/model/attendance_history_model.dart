import 'dart:convert';

AttendanceHistoryModel attendanceHistoryModelFromMap(String str) =>
    AttendanceHistoryModel.fromMap(json.decode(str));

String attendanceHistoryModelToMap(AttendanceHistoryModel data) =>
    json.encode(data.toMap());

class AttendanceHistoryModel {
  AttendanceHistoryModel({
    required this.success,
    required this.message,
    required this.records,
  });

  bool success;
  String message;
  List<Record> records;

  factory AttendanceHistoryModel.fromMap(Map<String, dynamic> json) =>
      AttendanceHistoryModel(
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
  List<int> numberOfPresent;
  List<int> numberOfAbsent;
  DateTime createdAt;
  DateTime updatedAt;
  bool isDelete;
  bool isActive;

  factory Record.fromMap(Map<String, dynamic> json) => Record(
        id: json["id"],
        institutionId: json["institution_id"],
        classId: json["class_id"],
        numberOfPresent:
            List<int>.from(json["number_of_present"].map((x) => x)),
        numberOfAbsent: List<int>.from(json["number_of_absent"].map((x) => x)),
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        isDelete: json["is_delete"],
        isActive: json["is_active"],
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "institution_id": institutionId,
        "class_id": classId,
        "number_of_present": List<dynamic>.from(numberOfPresent.map((x) => x)),
        "number_of_absent": List<dynamic>.from(numberOfAbsent.map((x) => x)),
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "is_delete": isDelete,
        "is_active": isActive,
      };
}
