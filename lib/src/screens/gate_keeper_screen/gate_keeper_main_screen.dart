import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:provider/provider.dart';

import '../../constants/colors.dart';
import '../../helper/utils/size_config.dart';
import '../../provider/common/bottom_provider.dart';
import '../../widgets/custom_widgets/bottom_nav_bar/custom_bottom_nav_bar.dart';
import '../../widgets/custom_widgets/dialog/exit_dialog.dart';
import '../common_screen/no_internet_screen.dart';

class GateKeeperMainScreen extends StatelessWidget {
  const GateKeeperMainScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return SafeArea(
      child: WillPopScope(
        onWillPop: () => showExitPopup(context),
        child: Provider.of<InternetConnectionStatus>(context) ==
                InternetConnectionStatus.disconnected
            ? const NoInternetScreen()
            : Scaffold(
                backgroundColor: CustomColor.backgroundColor,
                body:
                    // !internetConnectivityProvider.isNetworkAvailable
                    //     ? const NoInternetScreen()
                    //     :
                    Consumer<BottomProvider>(builder: (context, pro, _) {
                  return SizedBox(
                      child: pro.gateKeeperPages[pro.selectedBottomNavItem]);
                }),
                bottomNavigationBar: Consumer<BottomProvider>(
                    builder: (context, bottomProvider, _) {
                  return CustomBottomNavigationBar(
                    bottomProvider: bottomProvider,
                    bottomList: bottomProvider.gateKeeperBottomItems,
                    selectedItem: bottomProvider.selectedBottomNavItem,
                  );
                }),
              ),
      ),
    );
  }
}
