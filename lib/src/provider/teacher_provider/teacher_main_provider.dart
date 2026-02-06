import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../api/model/attendance_history_model.dart';
import '../../api/model/attendance_model.dart';
import '../../api/model/complete_attendance_model.dart';
import '../../api/model/student_attendance_detail_model.dart';
import '../../api/model/teacher_profile_model.dart';
import '../../api/model/teacher_searchable_model.dart';
import '../../api/repo/auth/auth_repo.dart';
import '../../api/repo/teacher_attendance/teacher_attendance_repo.dart';
import '../../cloud/firebase_helper.dart';
import '../../constants/local_storage_constant.dart';
import '../../helper/utils/date_time_format.dart';
import '../../helper/utils/loader_dialog.dart';
import '../../helper/utils/navigation.dart';
import '../../screens/common_screen/onboarding_screen/onboarding_screen.dart';
import '../../widgets/custom_widgets/dialog/verification_dialog.dart';
import '../../widgets/custom_widgets/dialog/verification_failed_dialog.dart';

class TeacherMainProvider extends ChangeNotifier {
  TextEditingController otherClassController = TextEditingController();
  TextEditingController selectClassController = TextEditingController();
  FlutterSecureStorage storage = const FlutterSecureStorage();
  TeacherProfileModel? teacherProfileModel;
  TeacherSearchableModel? teacherSearchableModel;
  String name = "";
  String employeeId = "";
  String mobileNumber = "";
  bool isImage = false;
  String? imageUrl = "";
  String? className;
  String studentId = "";
  AttendanceHistoryModel? attendanceHistoryModel;
  StudentAttendanceDetailModel? studentAttendanceDetailModel;
  List presentStudentIdList = [];
  bool isStudentVerifyButton = false;
  var classNo;
  late List<String> searchClassList;
  List<String> ClassData = [];
  int initialIndex = 0;

  String? onboard;
  String? reached_at_school;
  String? class_in;
  String? class_out;
  String? depart_from_school;

  CompleteAttendanceModel? completeAttendanceModel;
  List<NumberOfSent>? numberOfSent;
  TeacherMainProvider() {
    loadData();
    notifyListeners();
  }
  reset() {
    studentId = "";
    isStudentVerifyButton = false;
  }

  getTeacherProfileAndTodayAttendance() async {
    await getHomeData();
  }

  getHomeData() async {
    var res = await AuthRepository().getTeacherDetailsApi();

    presentStudentIdList.clear();
    if (res.statusCode == 200) {
      // await getCompletedStudentDetails();
      var data = jsonDecode(res.body);
      teacherProfileModel = TeacherProfileModel.fromMap(data);
      name = teacherProfileModel!.records[0].teacherName;
      employeeId = teacherProfileModel!.records[0].employeeId;
      mobileNumber = teacherProfileModel!.records[0].phoneNumber;
      isImage = teacherProfileModel!.records[0].isImage;
      imageUrl = teacherProfileModel!.records[0].imageFilename;

      if (teacherProfileModel!.records[0].isAllocated) {
        saveClassDetails(teacherProfileModel!);
        className = teacherProfileModel!.records[0].classNumber;
      } else {
        className = "Class unallocated";
      }
    }
    notifyListeners();
  }

  getCompletedStudentDetails() async {
    try {
      var response = await TeacherAttendanceRepo().getStudentAttendance();

      log(response.body);
      presentStudentIdList.clear();
      completeAttendanceModel =
          CompleteAttendanceModel(success: false, message: "", records: []);
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        completeAttendanceModel = CompleteAttendanceModel.fromMap(data);
        for (int i = 0; i < completeAttendanceModel!.records.length; i++) {
          if (completeAttendanceModel!.records[i].classAttendance == "absent") {
          } else {
            presentStudentIdList.add(completeAttendanceModel!.records[i].id);
          }
        }
      } else {
        completeAttendanceModel =
            CompleteAttendanceModel(success: false, message: "", records: []);
      }
    } catch (e) {
      completeAttendanceModel =
          CompleteAttendanceModel(success: false, message: "", records: []);
    }
    notifyListeners();
  }

  getProfile() async {
    var res = await AuthRepository().getTeacherDetailsApi();

    if (res.statusCode == 200) {
      var data = jsonDecode(res.body);
      teacherProfileModel = TeacherProfileModel.fromMap(data);
      name = teacherProfileModel!.records[0].teacherName;
      employeeId = teacherProfileModel!.records[0].employeeId;
      mobileNumber = teacherProfileModel!.records[0].phoneNumber;
      isImage = teacherProfileModel!.records[0].isImage;
      imageUrl = teacherProfileModel!.records[0].imageFilename;

      if (teacherProfileModel!.records[0].isAllocated) {
        saveClassDetails(teacherProfileModel!);
        className = teacherProfileModel!.records[0].classNumber;
      } else {
        className = "Class unallocated";
      }
    }
    notifyListeners();
  }

  saveClassDetails(TeacherProfileModel teacherProfileModel) async {
    await storage.write(
        key: LocalStorageConstant.classId,
        value: teacherProfileModel.records[0].classId.toString());
    await storage.write(
        key: LocalStorageConstant.classNumber,
        value: teacherProfileModel.records[0].classNumber.toString());
  }

  logout(context) async {
    await storage.delete(key: "isLogged");
    notifyListeners();
    removeAllScreenFromStack(context, const OnboardingScreen());
  }

  getAttendanceHistory() async {
    var response = await TeacherAttendanceRepo().getStudentAttendanceHistory();

    attendanceHistoryModel =
        AttendanceHistoryModel(success: false, message: "", records: []);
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

  void idChanged(String value) {
    studentId = value;

    if (value.isEmpty) {
      isStudentVerifyButton = false;
    } else {
      isStudentVerifyButton = true;
    }
    notifyListeners();
  }

  getStudentLiveAttendanceDetails(String institutionId, id) async {
    var res = await FireBaseHelper().getStudentDetails(institutionId, id);

    if (res.length == 0) {
      onboard = null;
      reached_at_school = null;
      class_in = null;
      class_out = null;
      depart_from_school = null;
    } else {
      try {
        onboard = checkValue(res[0]["onboarded"]);
        reached_at_school = checkValue(res[1]["reached_at_school"]);
        class_in = checkValue(res[2]["class_in"]);
        class_out = checkValue(res[3]["class_out"]);
        depart_from_school = checkValue(res[4]["depart_from_school"]);
        // onboard = res[0]["onboarded"] ?? "";
        // reached_at_school = res[1]["reached_at_school"] ?? "";
        // class_in = res[2]["class_in"] ?? "";
        // class_out = res[3]["class_out"] ?? "";
        // depart_from_school = res[4]["depart_from_school"] ?? "";
      } catch (e) {}
    }
    notifyListeners();
  }

  checkValue(value) {
    var valueKey;
    try {
      valueKey = value;
    } catch (e) {
      valueKey = null;
    }
    return valueKey;
  }

  void manualScan(BuildContext context, bool isClassIn, String classId) async {
    loaderDialog(context);
    Map params = {};
    params["student_id"] = studentId;
    params["role"] = "student";
    params["manual_scan"] = true;
    params["status"] = isClassIn ? "class-in" : "class-out";
    params["date"] = getCurrentDate("yyyy-MM-dd").toString();

    params["class_id"] = int.parse(classId);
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
        try {
          var data = jsonDecode(res.body);

          if (data["detail"]["message"] ==
              "This student is already scanned for class in") {
            showDialog(
                context: context,
                barrierDismissible: false,
                builder: (BuildContext context) {
                  return VerificationFailedDialog(
                    isBack: true,
                    status: isClassIn
                        ? "Student is already inside class kindly check again!!!!"
                        : "Student is already outside class kindly check again!!!!",
                  );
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
                return const VerificationFailedDialog(
                  isBack: true,
                  status: "Something went wrong",
                );
              });
        }
      }
    }
  }

  otherClass() async {
    otherClassController.text = "";
    var response = await TeacherAttendanceRepo().getSearchableClassData();

    teacherSearchableModel =
        TeacherSearchableModel.fromJson(jsonDecode(response.body));

    //

    notifyListeners();
  }

  loadData() async {
    searchClassList = List.from(ClassData);
    otherClassController.text = "";
    selectClassController.text = "";

    var res = await TeacherAttendanceRepo().getSearchableClassData();

    if (res.statusCode == 200) {
      final item = json.decode(res.body);
      teacherSearchableModel =
          TeacherSearchableModel.fromJson(jsonDecode(res.body));
      searchClassList.clear();
      ClassData.clear();
      for (int i = 0; i < teacherSearchableModel!.records.length; i++) {
        searchClassList
            .add(teacherSearchableModel!.records[i].classNumber.toString());

        ClassData.add(
            teacherSearchableModel!.records[i].classNumber.toString());
      }
    }
    log(res.body);
    notifyListeners();
  }

  onItemChanged(String value) {
    initialIndex = 0;

    searchClassList = ClassData.where(
            (string) => string.toLowerCase().contains(value.toLowerCase()))
        .toList();

    // if (searchInstituationList!.contains(instituationController.text)) {
    //   isButtonEnabled = true;
    // } else {
    //   isButtonEnabled = false;
    // }
    notifyListeners();
  }

  void onTap(index) {
    otherClassController.text = searchClassList[index];
    otherClassController.selection = TextSelection.fromPosition(
        TextPosition(offset: otherClassController.text.length));
    onItemChanged(searchClassList[index]);

    selectClassController.text = searchClassList[index];
    selectClassController.selection = TextSelection.fromPosition(
        TextPosition(offset: selectClassController.text.length));
    onItemChanged(searchClassList[index]);

    // if (sea!.contains(instituationController.text)) {
    //   isButtonEnabled = true;
    // } else {
    //   isButtonEnabled = false;
    // }
    notifyListeners();
  }

// onItemChanged(String value){
// initialIndex = -1;
// searchClassList = ClassData.where((string) =>
//  string.toLowerCase().contains(value.toLowerCase())).toList();
// notifyListeners();
// }

  onClassChanged(String value) {
    List<Map<String, dynamic>> result = [];
    if (value.isEmpty) {
      // result =
    }
    // initialIndex = 0;

    // searchInstituationList = institutationData
    //     .where((string) => string.toLowerCase().contains(value.toLowerCase()))
    //     .toList();

    // if (searchInstituationList!.contains(instituationController.text)) {
    //   isButtonEnabled = true;
    // } else {
    //   isButtonEnabled = false;
    // }
    // notifyListeners();
  }
}
