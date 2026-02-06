import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../api/model/attendance_history_model.dart';
import '../../api/model/attendance_model.dart';
import '../../api/model/complete_attendance_model.dart';
import '../../api/model/specific_student_model.dart';
import '../../api/model/student_attendance_detail_model.dart';
import '../../api/repo/teacher_attendance/teacher_attendance_repo.dart';
import '../../constants/colors.dart';
import '../../helper/utils/date_time_format.dart';
import '../../helper/utils/loader_dialog.dart';
import '../../helper/utils/navigation.dart';
import '../../helper/utils/toast_message.dart';
import '../../screens/teacher_module_screen/teacher_main_screen.dart';
import '../../widgets/custom_widgets/dialog/verification_dialog.dart';
import '../../widgets/custom_widgets/dialog/verification_failed_dialog.dart';

class TeacherScanProvider extends ChangeNotifier {
  String studentId = "";

  bool isVerifyButtonEnabled = false;
  List<NumberOfSent>? numberOfSent;
  bool isLoad = true;

  CompleteAttendanceModel? completeAttendanceModel;
  AttendanceHistoryModel? attendanceHistoryModel;
  StudentAttendanceDetailModel? studentAttendanceDetailModel;
  SpecificStudentDataModel? specificStudentDataModel;
  manualScan(context, bool classIn) async {
    loaderDialog(context);
    Map params = {};
    params["student_id"] = studentId;
    params["role"] = "student";
    params["manual_scan"] = true;
    params["status"] = classIn ? "class-in" : "class-out";
    params["date"] = getCurrentDate("yyyy-MM-dd").toString();

    // "status": "class-in"

    var res = await TeacherAttendanceRepo().manualScanAttendance(params);

    Navigator.of(context).pop();
    if (res.statusCode == 200) {
      var data = jsonDecode(res.body.toString());
      AttendanceDataModel dataModel = AttendanceDataModel.fromMap(data);
      showDialog(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return VerificationDialog(
              attendanceDataModel: dataModel,
            );
          });
    } else {
      if (res.statusCode == 400) {
        var data = jsonDecode(res.body);

        if (data["detail"]["message"] ==
            "This student is already scanned for class in") {
          VerificationFailedDialog(
            status: classIn
                ? "Student is already inside class kindly check again!!!!"
                : "Student is already outside class kindly check again!!!!",
          );
        }
      }
    }
  }

  void idChanged(String value) {
    studentId = value;

    if (value.isEmpty) {
      isVerifyButtonEnabled = false;
    } else {
      isVerifyButtonEnabled = true;
    }
    notifyListeners();
  }

  getCompletedStudentDetails({String? classNumber}) async {
    isLoad = true;

    var response = await TeacherAttendanceRepo()
        .getStudentAttendance(classNumber: classNumber);

    log("message");
    log(response.body);
    log(response.statusCode.toString());
    isLoad = false;

    if (completeAttendanceModel != null) {
      completeAttendanceModel!.records.clear();
    }
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      completeAttendanceModel = CompleteAttendanceModel.fromMap(data);
    } else {
      completeAttendanceModel = CompleteAttendanceModel(
          success: false, message: "No data", records: []);
    }
    notifyListeners();
  }

  postCompletedStudentDetails(
      String status, BuildContext context, String classId) async {
    loaderDialog(context);
    Map params = {};

    params["status"] = status;
    params["date"] = getCurrentDate('yyyy-MM-dd');
    params["class_id"] = classId;
// "date" : "2022-11-01"
    var response = await TeacherAttendanceRepo().postStudentAttendance(params);
    Navigator.of(context).pop();

    if (response.statusCode == 200) {
      toastMessage("Attendance data has been updated", CustomColor.greenColor,
          Colors.white);
      removeAllScreenFromStack(context, const TeacherMainScreen());
    } else if (response.statusCode == 400) {
      try {
        var data = jsonDecode(response.body);

        if (data["detail"]["message"] ==
            "Today attendance is already completed") {
          toastMessage("Today attendance is already completed",
              CustomColor.redColor, Colors.white);
        } else {
          toastMessage("${data["detail"]["message"]}", CustomColor.redColor,
              Colors.white);
        }
      } catch (e) {
        print(e.toString());
      }
    }
  }

  getAttendanceHistory() async {
    var response = await TeacherAttendanceRepo().getStudentAttendanceHistory();

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      attendanceHistoryModel = AttendanceHistoryModel.fromMap(data);
    }
  }

  getSpecificDateStudentHistory(int dateId) async {
    var response = await TeacherAttendanceRepo()
        .getSpecificDateStudentAttendanceHistory(dateId.toString());

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      studentAttendanceDetailModel = StudentAttendanceDetailModel.fromMap(data);
      numberOfSent = studentAttendanceDetailModel!.records[0].numberOfAbsent +
          studentAttendanceDetailModel!.records[0].numberOfPresent;
    }
  }

  getSpecificStudentHistory(String date, String studentId) async {
    var response = await TeacherAttendanceRepo()
        .getSpecificStudentAttendanceHistory(
            date.toString(), studentId.toString());

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      specificStudentDataModel = SpecificStudentDataModel.fromMap(data);
    } else if (response.statusCode == 404) {
      specificStudentDataModel = SpecificStudentDataModel(
          success: false, message: "Error", records: []);
    }
  }

  qrScan(Barcode barcode, BuildContext context, bool isStudent) async {
    var data = jsonDecode(barcode.rawValue.toString());
    var dat = jsonEncode(barcode.rawValue.toString());
    var dat1 = jsonEncode(dat);

    var institutionId = data["institution_id"].toString();
    studentId = data["id"].toString();

    notifyListeners();
  }
}
