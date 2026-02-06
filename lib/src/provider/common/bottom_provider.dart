import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:iconsax/iconsax.dart';

import '../../screens/common_screen/profile_screen/profile_screen.dart';
import '../../screens/gate_keeper_screen/bus_status_page/bus_status_page.dart';
import '../../screens/gate_keeper_screen/scan_page/scan_page.dart';
import '../../screens/nanny_screen/home_screen/home_screen.dart';
import '../../screens/nanny_screen/track_screen/track_root_screen.dart';
import '../../screens/teacher_module_screen/attendance/main_page/teacher_attendance_history.dart';
import '../../screens/teacher_module_screen/home/teacher_home_screen.dart';
import '../../screens/teacher_module_screen/profile/profile_screen.dart';
import '../../widgets/ui_model/bottom_nav_model.dart';

class BottomProvider extends ChangeNotifier {
  FlutterSecureStorage storage = const FlutterSecureStorage();

  int selectedBottomNavItem = 0;
  int previousPageIndex = 0;
  bool isAllocatedStatus = false;
  var parentTypes = ["Mother", "Father"];
  List<Widget> pages = [
    const NannyHomeScreen(),
    const TrackRootScreen(),
    const ProfileScreen()
  ];

  List<Widget> gateKeeperPages = [
    const ScanPage(),
    const BusStatusScreen(),
    const ProfileScreen()
  ];
  // List<Widget> teacherPages = [
  //   TeacherHomeScreen(),
  //   AttendanceScreen(),
  //   ProfileScreen()
  // ];
  List<Widget> teacherBottomPages = [
    const TeacherHomeScreen(),
    const TeacherAttendanceHistoryScreen(),
    const TeacherProfileScreen()
  ];
  Future<bool> checkAllocated() async {
    print("Check allocation");
    var isAllocatedStatus = await storage.read(key: "is_allocated");
    return isAllocatedStatus == "true" ? true : false;
  }

  List<BottomNavBarModel> studentDetailsBottomItems = [
    BottomNavBarModel(iconData: Iconsax.home_2, labelData: "Home"),
    BottomNavBarModel(iconData: Iconsax.radar_2, labelData: "Map"),
    BottomNavBarModel(iconData: Iconsax.user, labelData: "Profile"),
  ];
  List<BottomNavBarModel> gateKeeperBottomItems = [
    BottomNavBarModel(iconData: Iconsax.search_status_1, labelData: "Scan"),
    BottomNavBarModel(iconData: Iconsax.bus, labelData: "Buses"),
    BottomNavBarModel(iconData: Iconsax.user, labelData: "Profile"),
  ];
  List<BottomNavBarModel> teacherBottomItems = [
    BottomNavBarModel(iconData: Iconsax.home_2, labelData: "Home"),
    BottomNavBarModel(
        iconData: Iconsax.clipboard_tick, labelData: "Attendance"),
    BottomNavBarModel(iconData: Iconsax.user, labelData: "Profile"),
  ];

  changeDetailsNavigation(int index, BuildContext context) {
    previousPageIndex = selectedBottomNavItem;
    selectedBottomNavItem = index;

    notifyListeners();
  }
}
