class TeacherSearchableModel {
    TeacherSearchableModel({
        required this.success,
        required this.message,
        required this.records,
    });

    final bool? success;
    final String? message;
    final List<Record> records;

    factory TeacherSearchableModel.fromJson(Map<String, dynamic> json){ 
        return TeacherSearchableModel(
        success: json["success"],
        message: json["message"],
        records: json["records"] == null ? [] : List<Record>.from(json["records"]!.map((x) => Record.fromJson(x))),
    );
    }

}

class Record {
    Record({
        required this.id,
        required this.institutionId,
        required this.classNumber,
        required this.roomNumber,
        required this.classTeacher,
        required this.noOfStudents,
        required this.createdAt,
        required this.updatedAt,
        required this.createdBy,
        // required this.updatedBy,
        required this.isDelete,
        required this.isActive,
        required this.isScanned,
        required this.teacherDetails,
    });

    final int? id;
    final String? institutionId;
    final String? classNumber;
    final String? roomNumber;
    final int? classTeacher;
    final int? noOfStudents;
    final DateTime? createdAt;
    final DateTime? updatedAt;
    final int? createdBy;
    // final dynamic updatedBy;
    final bool? isDelete;
    final bool? isActive;
    final bool? isScanned;
    final TeacherDetails? teacherDetails;

    factory Record.fromJson(Map<String, dynamic> json){ 
        return Record(
        id: json["id"],
        institutionId: json["institution_id"],
        classNumber: json["class_number"],
        roomNumber: json["room_number"],
        classTeacher: json["class_teacher"],
        noOfStudents: json["no_of_students"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        createdBy: json["created_by"],
        // updatedBy: json["updated_by"]??null,
        isDelete: json["is_delete"],
        isActive: json["is_active"],
        isScanned: json["is_scanned"],
        teacherDetails: json["teacher_details"] == null ? null : TeacherDetails.fromJson(json["teacher_details"]),
    );
    }

}

class TeacherDetails {
    TeacherDetails({
        required this.id,
        required this.teacherName,
        required this.isImage,
        required this.imageFilename,
    });

    final int? id;
    final String? teacherName;
    final bool? isImage;
    final String? imageFilename;

    factory TeacherDetails.fromJson(Map<String, dynamic> json){ 
        return TeacherDetails(
        id: json["id"],
        teacherName: json["teacher_name"],
        isImage: json["is_image"],
        imageFilename: json["image_filename"],
    );
    }

}
