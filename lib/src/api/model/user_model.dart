import 'dart:convert';

UserModel userModelFromMap(String str) => UserModel.fromMap(json.decode(str));

String userModelToMap(UserModel data) => json.encode(data.toMap());

class UserModel {
  UserModel({
    required this.success,
    required this.message,
    required this.records,
  });

  bool success;
  String message;
  Records records;

  factory UserModel.fromMap(Map<String, dynamic> json) => UserModel(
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
    required this.employeeId,
    required this.role,
    required this.isImage,
    required this.updatedAt,
    required this.createdBy,
    required this.isDelete,
    required this.nannyName,
    required this.id,
    required this.institutionId,
    required this.phoneNumber,
    required this.createdAt,
    required this.updatedBy,
    required this.isActive,
    required this.accessToken,
    required this.refreshToken,
  });

  String employeeId;
  String role;
  bool isImage;
  dynamic updatedAt;
  int createdBy;
  bool isDelete;
  String nannyName;
  int id;
  String institutionId;
  String phoneNumber;
  DateTime createdAt;
  dynamic updatedBy;
  bool isActive;
  String accessToken;
  String refreshToken;

  factory Records.fromMap(Map<String, dynamic> json) => Records(
        employeeId: json["employee_id"],
        role: json["role"],
        isImage: json["is_image"],
        updatedAt: json["updated_at"],
        createdBy: json["created_by"],
        isDelete: json["is_delete"],
        nannyName: json["nanny_name"],
        id: json["id"],
        institutionId: json["institution_id"],
        phoneNumber: json["phone_number"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedBy: json["updated_by"],
        isActive: json["is_active"],
        accessToken: json["access_token"],
        refreshToken: json["refresh_token"],
      );

  Map<String, dynamic> toMap() => {
        "employee_id": employeeId,
        "role": role,
        "is_image": isImage,
        "updated_at": updatedAt,
        "created_by": createdBy,
        "is_delete": isDelete,
        "nanny_name": nannyName,
        "id": id,
        "institution_id": institutionId,
        "phone_number": phoneNumber,
        "created_at": createdAt.toIso8601String(),
        "updated_by": updatedBy,
        "is_active": isActive,
        "access_token": accessToken,
        "refresh_token": refreshToken,
      };
}
