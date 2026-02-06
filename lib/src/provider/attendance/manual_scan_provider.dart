import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';

import '../../api/model/attendance_model.dart';
import '../../api/model/nanny_attendance_model.dart';
import '../../api/repo/attendance/attendance.dart';
import '../../cloud/firebase_helper.dart';
import '../../constants/app_text.dart';
import '../../constants/local_storage_constant.dart';
import '../../helper/utils/loader_dialog.dart';
import '../../helper/utils/navigation.dart';
import '../../screens/gate_keeper_screen/gate_keeper_main_screen.dart';
import '../../screens/nanny_screen/main_screen/nanny_main_screen.dart';
import '../../widgets/custom_widgets/dialog/nanny_verfication_dialog.dart';
import '../../widgets/custom_widgets/dialog/verification_dialog.dart';
import '../../widgets/custom_widgets/dialog/verification_failed_dialog.dart';
import 'qr_scan_provider.dart';

class ManualScanProvider extends ChangeNotifier {
  String studentId = "";
  String nannyId = "";
  bool isVerifyButtonEnabled = false;
  bool isVerifyBusTabButtonEnabled = false;
  bool isVerifyStudentTabButtonEnabled = false;
  late AttendanceDataModel dataModel;
  FireBaseHelper helper = FireBaseHelper();
  FlutterSecureStorage storage = const FlutterSecureStorage();
  changeStatus() async {
    var status = await helper.getBusStatus();

    return status;
  }

  manualScan(context) async {
    loaderDialog(context);
    Map params = {};
    params["student_id"] = studentId;

    params["bus_status"] = await changeStatus();

    // var busStatus = await helper.getBusStatus();

    // params["bus_status"] =
    //     busStatus == "TRIP_COMPLETED" || busStatus == "OFFLINE"
    //         ? "ONLINE"
    //         : busStatus;

    var res = await AttendanceRepo().manualAttendance(params);

    Navigator.of(context).pop();
    if (res.statusCode == 200) {
      var data = jsonDecode(res.body.toString());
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
      if (res.statusCode == 400) {
        try {
          var data = jsonDecode(res.body.toString());
          if (data["detail"]["message"] != null) {
            showDialog(
                context: context,
                barrierDismissible: false,
                builder: (BuildContext context) {
                  return VerificationFailedDialog(
                      isBack: true, status: data["detail"]["message"]);
                });
          } else {
            showDialog(
                context: context,
                barrierDismissible: false,
                builder: (BuildContext context) {
                  return const VerificationFailedDialog(
                      isBack: true, status: "Something went wrong");
                });
          }
        } catch (e) {
          showDialog(
              context: context,
              barrierDismissible: false,
              builder: (BuildContext context) {
                return const VerificationFailedDialog(
                    isBack: true, status: "Something went wrong");
              });
        }
      }
    }
  }

  void idChanged(String value) {
    studentId = value;

    if (value.isEmpty) {
      isVerifyButtonEnabled = false;
      isVerifyStudentTabButtonEnabled = false;
    } else {
      isVerifyButtonEnabled = true;
      isVerifyStudentTabButtonEnabled = true;
    }
    notifyListeners();
  }

  void nannyIdChanged(String value) {
    nannyId = value;

    if (value.isEmpty) {
      isVerifyBusTabButtonEnabled = false;
    } else {
      isVerifyBusTabButtonEnabled = true;
    }
    notifyListeners();
  }

  gateKeeperStudentScan(BuildContext context) async {
    loaderDialog(context);
    Map params = {};
    params["student_id"] = studentId;

    var res = await AttendanceRepo().manualAttendance(params);

    Navigator.of(context).pop();
    if (res.statusCode == 200) {
      var data = jsonDecode(res.body.toString());
      dataModel = AttendanceDataModel.fromMap(data);
      showDialog(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return VerificationDialog(
              attendanceDataModel: dataModel,
            );
          });
      removeState();
    } else {
      if (res.statusCode == 400) {
        try {
          var data = jsonDecode(res.body.toString());
          if (data["detail"]["message"] != null) {
            showDialog(
                context: context,
                barrierDismissible: false,
                builder: (BuildContext context) {
                  return VerificationFailedDialog(
                      isBack: true, status: data["detail"]["message"]);
                });
          } else {
            showDialog(
                context: context,
                barrierDismissible: false,
                builder: (BuildContext context) {
                  return const VerificationFailedDialog(
                      isBack: true, status: "Something went wrong");
                });
          }
        } catch (e) {
          showDialog(
              context: context,
              barrierDismissible: false,
              builder: (BuildContext context) {
                return const VerificationFailedDialog(
                    isBack: true, status: "Something went wrong");
              });
        }
      }
    }
  }

  gateKeeperBusScan(BuildContext context) async {
    loaderDialog(context);
    Map params = {};
    params["nanny_id"] = nannyId;

    var res = await AttendanceRepo().manualBusAttendance(params);

    Navigator.of(context).pop();
    if (res.statusCode == 200) {
      var data = jsonDecode(res.body.toString());

      NannyNotificationModel nannyNotificationModel =
          NannyNotificationModel.fromMap(data);

      showDialog(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return NannyVerificationDialog(
                attendanceDataModel: nannyNotificationModel);
          });
      removeState();
    } else {
      if (res.statusCode == 400) {
        try {
          var data = jsonDecode(res.body.toString());
          if (data["detail"]["message"] != null) {
            showDialog(
                context: context,
                barrierDismissible: false,
                builder: (BuildContext context) {
                  return VerificationFailedDialog(
                      isBack: true, status: data["detail"]["message"]);
                });
          } else {
            showDialog(
                context: context,
                barrierDismissible: false,
                builder: (BuildContext context) {
                  return const VerificationFailedDialog(
                      isBack: true, status: "Something went wrong");
                });
          }
        } catch (e) {
          showDialog(
              context: context,
              barrierDismissible: false,
              builder: (BuildContext context) {
                return const VerificationFailedDialog(
                    isBack: true, status: "Something went wrong");
              });
        }
      }
    }
  }

  goBackScan(BuildContext context, {bool isback = false}) async {
    var category = await storage.read(key: LocalStorageConstant.category);
    switch (category) {
      case AppText.teacher:
        Navigator.pop(context);
        break;
      case AppText.nanny:
        if (!isback) {
          try {
            context.read<QRScanProvider>().controller.dispose();
          } catch (e) {
            debugPrint(e.toString());
          }
        }
        isback
            ? Navigator.pop(context)
            : removeAllScreenFromStack(
                context, const NannyMainScreen(isAllocatedStatus: true));
        break;
      case AppText.gateKeeper:
        if (!isback) {
          try {
            context.read<QRScanProvider>().controller.dispose();
          } catch (e) {
            debugPrint(e.toString());
          }
        }
        isback
            ? Navigator.pop(context)
            : removeAllScreenFromStack(context, const GateKeeperMainScreen());
        break;
    }
  }

  removeState() {
    isVerifyButtonEnabled = false;
    isVerifyBusTabButtonEnabled = false;
    isVerifyStudentTabButtonEnabled = false;
    notifyListeners();
  }
}
