import 'dart:convert';

TeacherProfileModel teacherProfileModelFromMap(String str) =>
    TeacherProfileModel.fromMap(json.decode(str));

String teacherProfileModelToMap(TeacherProfileModel data) =>
    json.encode(data.toMap());

class TeacherProfileModel {
  TeacherProfileModel({
    required this.success,
    required this.message,
    required this.records,
  });

  bool success;
  String message;
  List<Record> records;

  factory TeacherProfileModel.fromMap(Map<String, dynamic> json) =>
      TeacherProfileModel(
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
  Record(
      {required this.id,
      required this.teacherName,
      required this.deviceToken,
      required this.deviceId,
      required this.employeeId,
      required this.phoneNumber,
      required this.isImage,
      required this.imageFilename,
      required this.isAllocated,
      required this.classNumber,
      required this.classId});

  int id;
  String teacherName;
  String deviceToken;
  String deviceId;
  String employeeId;
  String phoneNumber;
  bool isImage;
  dynamic imageFilename;
  bool isAllocated;
  String? classNumber;
  int? classId;

  factory Record.fromMap(Map<String, dynamic> json) => Record(
        id: json["id"],
        teacherName: json["teacher_name"],
        deviceToken: json["device_token"],
        deviceId: json["device_id"],
        employeeId: json["employee_id"],
        phoneNumber: json["phone_number"],
        isImage: json["is_image"],
        imageFilename: json["image_filename"],
        isAllocated: json["is_allocated"],
        classNumber: json["class_number"]??null,
        classId: json["class_id"]??null,
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "teacher_name": teacherName,
        "device_token": deviceToken,
        "device_id": deviceId,
        "employee_id": employeeId,
        "phone_number": phoneNumber,
        "is_image": isImage,
        "image_filename": imageFilename,
        "is_allocated": isAllocated,
        "class_number": classNumber,
        "class_id": classId,
      };
}
