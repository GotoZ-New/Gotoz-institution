// To parse this JSON data, do
//
//     final specificStudentDataModel = specificStudentDataModelFromMap(jsonString);

import 'dart:convert';

SpecificStudentDataModel specificStudentDataModelFromMap(String str) =>
    SpecificStudentDataModel.fromMap(json.decode(str));

String specificStudentDataModelToMap(SpecificStudentDataModel data) =>
    json.encode(data.toMap());

class SpecificStudentDataModel {
  SpecificStudentDataModel({
    required this.success,
    required this.message,
    required this.records,
  });

  bool success;
  String message;
  List<Record> records;

  factory SpecificStudentDataModel.fromMap(Map<String, dynamic> json) =>
      SpecificStudentDataModel(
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
    required this.studentId,
    required this.imageFilename,
    required this.studentHistory,
  });

  int id;
  String studentId;
  String imageFilename;
  StudentHistory studentHistory;

  factory Record.fromMap(Map<String, dynamic> json) => Record(
        id: json["id"],
        studentId: json["student_id"],
        imageFilename: json["image_filename"],
        studentHistory: StudentHistory.fromMap(json["student_history"]),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "student_id": studentId,
        "image_filename": imageFilename,
        "student_history": studentHistory.toMap(),
      };
}

class StudentHistory {
  StudentHistory({
    required this.onboarded,
    required this.reachedAtSchool,
    required this.classIn,
    required this.classOut,
    required this.departFromSchool,
    required this.atHome,
  });

  dynamic onboarded;
  dynamic reachedAtSchool;
  dynamic classIn;
  dynamic classOut;
  dynamic departFromSchool;
  dynamic atHome;

  factory StudentHistory.fromMap(Map<String, dynamic> json) => StudentHistory(
        onboarded: json["onboarded"] == null
            ? null
            : DateTime.parse(json["onboarded"]),
        reachedAtSchool: json["reached_at_school"] == null
            ? null
            : DateTime.parse(json["reached_at_school"]),
        classIn:
            json["class_in"] == null ? null : DateTime.parse(json["class_in"]),
        classOut: json["class_out"] == null
            ? null
            : DateTime.parse(json["class_out"]),
        departFromSchool: json["depart_from_school"] == null
            ? null
            : DateTime.parse(json["depart_from_school"]),
        atHome:
            json["at_home"] == null ? null : DateTime.parse(json["at_home"]),
      );

  Map<String, dynamic> toMap() => {
        "onboarded": onboarded,
        "reached_at_school": reachedAtSchool.toIso8601String(),
        "class_in": classIn.toIso8601String(),
        "class_out": classOut.toIso8601String(),
        "depart_from_school": departFromSchool.toIso8601String(),
        "at_home": atHome.toIso8601String(),
      };
}
