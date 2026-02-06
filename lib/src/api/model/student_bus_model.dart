class StudentBusInOutModel {
    StudentBusInOutModel({
        required this.success,
        required this.message,
        required this.records,
    });

    final bool? success;
    final String? message;
    final List<Record> records;

    factory StudentBusInOutModel.fromJson(Map<String, dynamic> json){ 
        return StudentBusInOutModel(
        success: json["success"],
        message: json["message"],
        records: json["records"] == null ? [] : List<Record>.from(json["records"]!.map((x) => Record.fromJson(x))),
    );
    }

}

class Record {
    Record({
        required this.id,
        required this.studentName,
        required this.isImage,
        required this.imageFilename,
        required this.busId,
        required this.status,
    });

    final int? id;
    final String? studentName;
    final bool? isImage;
    final String? imageFilename;
    final int? busId;
    final String? status;

    factory Record.fromJson(Map<String, dynamic> json){ 
        return Record(
        id: json["id"],
        studentName: json["student_name"],
        isImage: json["is_image"],
        imageFilename: json["image_filename"],
        busId: json["bus_id"],
        status: json["status"],
    );
    }

}
