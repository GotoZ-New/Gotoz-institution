import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';

import '../../api/model/gate_keeper_profile_model.dart';
import '../../api/model/nanny_profile_model.dart';
import '../../api/model/teacher_profile_model.dart';
import '../../api/repo/auth/auth_repo.dart';
import '../../constants/app_text.dart';
import '../../constants/local_storage_constant.dart';
import '../../helper/utils/loader_dialog.dart';
import '../../helper/utils/navigation.dart';
import '../../helper/utils/toast_message.dart';
import '../../screens/common_screen/onboarding_screen/onboarding_screen.dart';
import '../nanny/nanny_provider.dart';

class ProfileProvider extends ChangeNotifier {
  GateKeeperProfileModel? gateKeeperProfileModel;
  NannyProfileModel? nannyProfileModel;
  TeacherProfileModel? teacherProfileModel;
  String name = "";
  String employeeId = "";
  String mobileNumber = "";
  bool isImage = false;
  String? imageUrl = "";
  String? className;
  FlutterSecureStorage storage = const FlutterSecureStorage();
  logout(context) async {
    var category = await storage.read(key: LocalStorageConstant.category);
    switch (category) {
      case AppText.nanny:
        nannyLogout(context);
        break;

      default:
        await storage.deleteAll();
        notifyListeners();
        removeAllScreenFromStack(context, const OnboardingScreen());
    }
  }

  getProfile() async {
    var category = await storage.read(key: LocalStorageConstant.category);
    switch (category) {
      case AppText.teacher:
        teacherProfile();
        break;

      case AppText.nanny:
        nannyProfile();
        break;

      case AppText.gateKeeper:
        gateKeeperProfile();
        break;
    }
  }

  nannyProfile() async {
    className = null;
    var res = await AuthRepository().getNannyDetailsApi();
    print(res.statusCode);
    print(res.body);
    if (res.statusCode == 200) {
      var data = jsonDecode(res.body);
      nannyProfileModel = NannyProfileModel.fromMap(data);
      name = nannyProfileModel!.records[0].nannyName;
      employeeId = nannyProfileModel!.records[0].employeeId;
      mobileNumber = nannyProfileModel!.records[0].phoneNumber;
      isImage = nannyProfileModel!.records[0].isImage;
      imageUrl = nannyProfileModel!.records[0].imageFilename;
    }
    notifyListeners();
  }

  teacherProfile() async {
    var res = await AuthRepository().getTeacherDetailsApi();
    print(res.statusCode);
    print(res.body);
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

  gateKeeperProfile() async {
    className = null;

    var res = await AuthRepository().getGateKeeperDetailsApi();
    print(res.statusCode);
    print(res.body);
    if (res.statusCode == 200) {
      var data = jsonDecode(res.body);
      gateKeeperProfileModel = GateKeeperProfileModel.fromMap(data);
      name = gateKeeperProfileModel!.records[0].gateKeeperName;
      employeeId = gateKeeperProfileModel!.records[0].employeeId;
      mobileNumber = gateKeeperProfileModel!.records[0].phoneNumber;
      isImage = gateKeeperProfileModel!.records[0].isImage;
      imageUrl = gateKeeperProfileModel!.records[0].imageFilename;
    }
    notifyListeners();
  }

  nannyLogout(BuildContext context) async {
    loaderDialog(context);
    var res = await AuthRepository().logout();
    Navigator.pop(context);
    print(res.statusCode);
    print(res.body);
    if (res.statusCode == 200) {
      context.read<NannyProvider>().isSlideToStart = false;
      await storage.deleteAll();
      notifyListeners();
      removeAllScreenFromStack(context, const OnboardingScreen());
    } else {
      errorToastMessage("Something went wrong");
    }
  }
}
