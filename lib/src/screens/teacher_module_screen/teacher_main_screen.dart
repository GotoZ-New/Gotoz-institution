import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:provider/provider.dart';

import '../../constants/colors.dart';
import '../../helper/utils/size_config.dart';
import '../../provider/common/bottom_provider.dart';
import '../../widgets/custom_widgets/bottom_nav_bar/custom_bottom_nav_bar.dart';
import '../../widgets/custom_widgets/dialog/exit_dialog.dart';
import '../common_screen/no_internet_screen.dart';

class TeacherMainScreen extends StatelessWidget {
  const TeacherMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    // InternetConnectivityProvider internetConnectivityProvider =
    //     Provider.of<InternetConnectivityProvider>(context, listen: true);

    return Provider.of<InternetConnectionStatus>(context) ==
            InternetConnectionStatus.disconnected
        ? const NoInternetScreen()
        : SafeArea(
            child:
                // !internetConnectivityProvider.isNetworkAvailable
                //     ? const NoInternetScreen()
                //     :
                WillPopScope(
              onWillPop: () => showExitPopup(context),
              child: Scaffold(
                backgroundColor: CustomColor.backgroundColor,
                body: Consumer<BottomProvider>(builder: (context, pro, _) {
                  return SizedBox(
                      child: pro.teacherBottomPages[pro.selectedBottomNavItem]);
                }),
                bottomNavigationBar: Consumer<BottomProvider>(
                    builder: (context, bottomProvider, _) {
                  return CustomBottomNavigationBar(
                    bottomProvider: bottomProvider,
                    bottomList: bottomProvider.teacherBottomItems,
                    selectedItem: bottomProvider.selectedBottomNavItem,
                  );
                }),
              ),
            ),
          );
  }
}
