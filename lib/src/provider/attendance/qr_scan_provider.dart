import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../api/model/attendance_model.dart';
import '../../api/model/nanny_attendance_model.dart';
import '../../api/repo/attendance/attendance.dart';
import '../../cloud/firebase_helper.dart';
import '../../constants/app_text.dart';
import '../../constants/local_storage_constant.dart';
import '../../helper/utils/loader_dialog.dart';
import '../../helper/utils/navigation.dart';
import '../../screens/common_screen/scan_screen/gate_keeper_scan/manual_id_scan_screen.dart';
import '../../screens/common_screen/scan_screen/manual_student_id_scan_screen.dart';
import '../../widgets/custom_widgets/dialog/nanny_verfication_dialog.dart';
import '../../widgets/custom_widgets/dialog/verification_dialog.dart';
import '../../widgets/custom_widgets/dialog/verification_failed_dialog.dart';

class QRScanProvider extends ChangeNotifier {
  var institutionId = " 0";
  var studentId = "";
  late AttendanceDataModel dataModel;
  final storage = const FlutterSecureStorage();
  late MobileScannerController controller;

  FireBaseHelper helper = FireBaseHelper();
  bool isStarted = true;
  changeScanStatus(bool status) {
    print("Tapped");
    isStarted = status;
    print("Status");
    print(status);
    notifyListeners();
  }

  qrScan(Barcode barcode, BuildContext context, bool isStudent,
      MobileScannerController controller) async {
    var category = await storage.read(key: LocalStorageConstant.category);
    switch (category) {
      case AppText.nanny:
        nannyQRCodeScan(barcode, context);
        break;
      case AppText.gateKeeper:
        gateKeeperQRCodeScan(barcode, context, isStudent);
        break;
    }
  }

  goManualScan(BuildContext context) async {
    var category = await storage.read(key: LocalStorageConstant.category);
    switch (category) {
      case AppText.teacher:
        // replacementScreen(context, TeacherHomeScreen());
        break;
      case AppText.nanny:
        navigationToScreen(context, const ManualStudentIdScan());
        break;
      case AppText.gateKeeper:
        replacementScreen(context, const GateKeeperManualIDScan());
        break;
    }
  }

  nannyQRCodeScan(Barcode barcode, BuildContext context,
      {bool isStudent = true}) async {
    try {
      var data = jsonDecode(barcode.rawValue.toString());
      var dat = jsonEncode(barcode.rawValue.toString());
      var dat1 = jsonEncode(dat);

      institutionId = data["institution_id"].toString();
      studentId = data["id"].toString();
      var role = data["role"].toString();
      if (role == "student") {
        await scanAPI(int.parse(studentId), context, isStudent);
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
    notifyListeners();
  }

  gateKeeperQRCodeScan(
      Barcode barcode, BuildContext context, bool isStudent) async {
    try {
      var data = jsonDecode(barcode.rawValue.toString());

      print(data);
      institutionId = data["institution_id"].toString();
      studentId = data["id"].toString();
      var role = data["role"].toString();
      var id = await storage.read(key: "institution_id");
      print(role);
      if (id == institutionId) {
        if (isStudent && role == "student") {
          await scanAPI(
            int.parse(studentId),
            context,
            true,
          );
        } else if (!isStudent && role == "nanny") {
          await scanAPI(
            int.parse(studentId),
            context,
            false,
          );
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

  changeStatus() async {
    var status = await helper.getBusStatus();

    return status;
  }

  scanAPI(int studentId, context, bool isStudent) async {
    loaderDialog(context);
    Map params = {};
    params["id"] = studentId;
    params["bus_status"] = await changeStatus();

    print(params);
    print(studentId);
    var res = await AttendanceRepo().scanAttendance(
      params,
      isStudent,
    );
    print(res.statusCode);
    print(res.body);
    Navigator.of(context).pop();
    if (res.statusCode == 200) {
      var data = jsonDecode(res.body.toString());

      if (isStudent) {
        dataModel = AttendanceDataModel.fromMap(data);
        showDialog(
            context: context,
            barrierDismissible: false,
            builder: (BuildContext context) {
              return VerificationDialog(
                attendanceDataModel: dataModel,
              );
            });
      } else {
        NannyNotificationModel nannyModel =
            NannyNotificationModel.fromMap(data);
        showDialog(
            context: context,
            barrierDismissible: false,
            builder: (BuildContext context) {
              return NannyVerificationDialog(
                attendanceDataModel: nannyModel,
              );
            });
      }
    } else if (res.statusCode == 400) {
      try {
        var data = jsonDecode(res.body.toString());

        if (data["detail"]["message"] ==
            "Your previous status should be at home") {
          showDialog(
              context: context,
              barrierDismissible: false,
              builder: (BuildContext context) {
                return const VerificationFailedDialog(
                    status: "Your previous status should be at home");
              });
        } else {
          showDialog(
              context: context,
              barrierDismissible: false,
              builder: (BuildContext context) {
                return VerificationFailedDialog(
                    status: data["detail"]["message"]);
              });
        }
      } catch (e) {
        showDialog(
            context: context,
            barrierDismissible: false,
            builder: (BuildContext context) {
              return const VerificationFailedDialog();
            });
      }
    } else {
      // toastMessage("Invalid QR code", CustomColor.redColor,
      //     CustomColor.buttonBackground);
    }
  }
}
