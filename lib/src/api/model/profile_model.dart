import 'dart:convert';

ProfileModel profileModelFromMap(String str) =>
    ProfileModel.fromMap(json.decode(str));

String profileModelToMap(ProfileModel data) => json.encode(data.toMap());

class ProfileModel {
  ProfileModel({
    required this.success,
    required this.message,
    required this.records,
  });

  bool success;
  String message;
  List<Record> records;

  factory ProfileModel.fromMap(Map<String, dynamic> json) => ProfileModel(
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
    required this.nannyName,
    required this.employeeId,
    required this.phoneNumber,
    required this.isImage,
    required this.imageFilename,
  });

  String nannyName;
  String employeeId;
  String phoneNumber;
  bool isImage;
  dynamic imageFilename;

  factory Record.fromMap(Map<String, dynamic> json) => Record(
        nannyName: json["nanny_name"],
        employeeId: json["employee_id"],
        phoneNumber: json["phone_number"],
        isImage: json["is_image"],
        imageFilename: json["image_filename"],
      );

  Map<String, dynamic> toMap() => {
        "nanny_name": nannyName,
        "employee_id": employeeId,
        "phone_number": phoneNumber,
        "is_image": isImage,
        "image_filename": imageFilename,
      };
}
