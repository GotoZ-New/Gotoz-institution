import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../helper/utils/navigation.dart';
import '../../screens/nanny_screen/main_screen/nanny_main_screen.dart';

import '../../constants/app_text.dart';
import '../../constants/local_storage_constant.dart';
import '../../screens/common_screen/onboarding_screen/onboarding_screen.dart';
import '../../screens/gate_keeper_screen/gate_keeper_main_screen.dart';
import '../../screens/teacher_module_screen/teacher_main_screen.dart';

class SplashProvider extends ChangeNotifier {
  bool isOnboardingCompleted = false;
  bool isLogged = false;

  final storage = const FlutterSecureStorage();

  checkLogged() async {
    var isLoggedStatus = await storage.read(key: "isLogged");

    if (isLoggedStatus == "true") {
      print("You already logged");
      isLogged = true;
    } else {
      print("N");
    }
    notifyListeners();
  }

  void initialization(context) async {
    checkLogged();
    Timer(const Duration(milliseconds: 1000), () => goNext(context));
  }

  goNext(context) async {
    var isAllocatedStatus = await storage.read(key: "is_allocated");

    if (isLogged) {
      var category = await storage.read(key: LocalStorageConstant.category);
      switch (category) {
        case AppText.teacher:
          replacementScreen(context, const TeacherMainScreen());
          break;
        case AppText.nanny:
          replacementScreen(
            context,
            NannyMainScreen(
              isAllocatedStatus: isAllocatedStatus == "true" ? true : false,
            ),
          );
          break;
        case AppText.gateKeeper:
          replacementScreen(context, const GateKeeperMainScreen());
          break;
      }

      // replacementScreen(
      //     context,
      //     NannyMainScreen(
      //       isAllocatedStatus: isAllocatedStatus == "true" ? true : false,
      //     ));
    } else {
      replacementScreen(context, const OnboardingScreen());
    }
  }
}
