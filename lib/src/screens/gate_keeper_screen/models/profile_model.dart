class GateKeeper {
    GateKeeper({
        required this.success,
        required this.message,
        required this.records,
    });

    final bool? success;
    final String? message;
    final List<Record> records;

    factory GateKeeper.fromJson(Map<String, dynamic> json){ 
        return GateKeeper(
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
        required this.employeeId,
        required this.gateKeeperName,
        required this.role,
        required this.phoneNumber,
        required this.bloodGroup,
        required this.isImage,
        required this.imageFilename,
        required this.qrImage,
        required this.qrFilename,
        required this.deviceId,
        required this.deviceToken,
        required this.isAllocated,
        required this.createdAt,
        required this.updatedAt,
        required this.createdBy,
        required this.updatedBy,
        required this.isDelete,
        required this.isActive,
    });

    final int? id;
    final String? institutionId;
    final String? employeeId;
    final String? gateKeeperName;
    final String? role;
    final String? phoneNumber;
    final String? bloodGroup;
    final bool? isImage;
    final dynamic imageFilename;
    final bool? qrImage;
    final String? qrFilename;
    final String? deviceId;
    final String? deviceToken;
    final bool? isAllocated;
    final DateTime? createdAt;
    final DateTime? updatedAt;
    final int? createdBy;
    final dynamic updatedBy;
    final bool? isDelete;
    final bool? isActive;

    factory Record.fromJson(Map<String, dynamic> json){ 
        return Record(
        id: json["id"],
        institutionId: json["institution_id"],
        employeeId: json["employee_id"],
        gateKeeperName: json["gate_keeper_name"],
        role: json["role"],
        phoneNumber: json["phone_number"],
        bloodGroup: json["blood_group"],
        isImage: json["is_image"],
        imageFilename: json["image_filename"],
        qrImage: json["qr_image"],
        qrFilename: json["qr_filename"],
        deviceId: json["device_id"],
        deviceToken: json["device_token"],
        isAllocated: json["is_allocated"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        createdBy: json["created_by"],
        updatedBy: json["updated_by"],
        isDelete: json["is_delete"],
        isActive: json["is_active"],
    );
    }

}
