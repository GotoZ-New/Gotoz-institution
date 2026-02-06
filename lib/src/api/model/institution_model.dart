import 'dart:convert';

InstitutionModel institutionModelFromMap(String str) =>
    InstitutionModel.fromMap(json.decode(str));

String institutionModelToMap(InstitutionModel data) =>
    json.encode(data.toMap());

class InstitutionModel {
  InstitutionModel({
    required this.success,
    required this.message,
    required this.records,
    required this.totalrecords,
  });

  bool success;
  String message;
  List<Record> records;
  int totalrecords;

  factory InstitutionModel.fromMap(Map<String, dynamic> json) =>
      InstitutionModel(
        success: json["success"],
        message: json["message"],
        records:
            List<Record>.from(json["records"].map((x) => Record.fromMap(x))),
        totalrecords: json["totalrecords"],
      );

  Map<String, dynamic> toMap() => {
        "success": success,
        "message": message,
        "records": List<dynamic>.from(records.map((x) => x.toMap())),
        "totalrecords": totalrecords,
      };
}

class Record {
  Record({
    required this.institutionId,
    required this.institutionName,
  });

  String institutionId;
  String institutionName;

  factory Record.fromMap(Map<String, dynamic> json) => Record(
        institutionId: json["institution_id"],
        institutionName: json["institution_name"],
      );

  Map<String, dynamic> toMap() => {
        "institution_id": institutionId,
        "institution_name": institutionName,
      };
}
