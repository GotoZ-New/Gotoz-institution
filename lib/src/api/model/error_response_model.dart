import 'dart:convert';

ErrorResponse errorResponseFromMap(String str) =>
    ErrorResponse.fromMap(json.decode(str));

String errorResponseToMap(ErrorResponse data) => json.encode(data.toMap());

class ErrorResponse {
  ErrorResponse({
    required this.detail,
  });

  Detail detail;

  factory ErrorResponse.fromMap(Map<String, dynamic> json) => ErrorResponse(
        detail: Detail.fromMap(json["detail"]),
      );

  Map<String, dynamic> toMap() => {
        "detail": detail.toMap(),
      };
}

class Detail {
  Detail({
    required this.success,
    required this.message,
  });

  bool success;
  String message;

  factory Detail.fromMap(Map<String, dynamic> json) => Detail(
        success: json["success"],
        message: json["message"],
      );

  Map<String, dynamic> toMap() => {
        "success": success,
        "message": message,
      };
}
