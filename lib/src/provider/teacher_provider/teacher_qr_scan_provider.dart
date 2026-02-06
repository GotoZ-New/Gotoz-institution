import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../api/model/attendance_model.dart';
import '../../api/model/error_response_model.dart';
import '../../api/repo/teacher_attendance/teacher_attendance_repo.dart';
import '../../helper/utils/date_time_format.dart';
import '../../helper/utils/loader_dialog.dart';
import '../../widgets/custom_widgets/dialog/verification_dialog.dart';
import '../../widgets/custom_widgets/dialog/verification_failed_dialog.dart';

class TeacherQRScanProvider extends ChangeNotifier {
  FlutterSecureStorage storage = const FlutterSecureStorage();

  qrScan(Barcode barcode, BuildContext context, bool classIn,
      String classId) async {
    try {
      var data = jsonDecode(barcode.rawValue.toString());

      var institutionId = data["institution_id"].toString();
      var studentId = data["id"].toString();
      var role = data["role"].toString();

      var id = await storage.read(key: "institution_id");
      if (id == institutionId) {
        if (role == "student") {
          await scanAPI(int.parse(studentId), context, classIn, classId);
        } else {
          showDialog(
              context: context,
              barrierDismissible: false,
              builder: (BuildContext context) {
                return const VerificationFailedDialog(
                  status: "Sorry you are not allowed to scan this ID",
                );
              });
        }
      } else {
        showDialog(
            context: context,
            barrierDismissible: false,
            builder: (BuildContext context) {
              return const VerificationFailedDialog(
                status: "Sorry you are not allowed to scan this ID",
              );
            });
      }
    } catch (e) {
      showDialog(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return const VerificationFailedDialog(
              status: "Sorry you are not allowed to scan this ID",
            );
          });
    }
  }

  scanAPI(int studentId, context, bool classIn, String classId) async {
    loaderDialog(context);
    Map params = {};
    params["id"] = studentId;
    params["role"] = "student";
    params["manual_scan"] = false;
    params["status"] = classIn ? "class-in" : "class-out";
    params["date"] = getCurrentDate("yyyy-MM-dd").toString();

    params["class_id"] = int.parse(classId);

    var res = await TeacherAttendanceRepo().qrScanAttendance(
      params,
    );

    Navigator.of(context).pop();
    if (res.statusCode == 200) {
      var data = jsonDecode(res.body.toString());

      AttendanceDataModel attendanceDataModel =
          AttendanceDataModel.fromMap(data);
      showDialog(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return VerificationDialog(
              attendanceDataModel: attendanceDataModel,
            );
          });
    } else if (res.statusCode == 400) {
      var data = jsonDecode(res.body.toString());
      try {
        ErrorResponse errorResponse = ErrorResponse.fromMap(data);
        if (errorResponse.detail.message ==
            "Your bus out status is not updated") {
          showDialog(
              context: context,
              barrierDismissible: false,
              builder: (BuildContext context) {
                return VerificationFailedDialog(
                    status: errorResponse.detail.message);
              });
        } else if (errorResponse.detail.message ==
            "Your class in status is not updated") {
          showDialog(
              context: context,
              barrierDismissible: false,
              builder: (BuildContext context) {
                return VerificationFailedDialog(
                    status: errorResponse.detail.message);
              });
        } else {
          showDialog(
              context: context,
              barrierDismissible: false,
              builder: (BuildContext context) {
                return VerificationFailedDialog(
                    status: errorResponse.detail.message);
              });
        }
      } catch (e) {
        showDialog(
            context: context,
            barrierDismissible: false,
            builder: (BuildContext context) {
              return VerificationFailedDialog(
                status: classIn
                    ? "Student is already inside class kindly check again!!!!"
                    : "Student is already outside class kindly check again!!!!",
              );
            });
      }
      //  if(errorResponse.detail.message==)
      // showDialog(
      //     context: context,
      //     barrierDismissible: false,
      //     builder: (BuildContext context) {
      //       return VerificationFailedDialog(
      //         status: classIn
      //             ? "Student is already inside class kindly check again!!!!"
      //             : "Student is already outside class kindly check again!!!!",
      //       );
      // });
    }
  }
}
