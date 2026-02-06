import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

import '../../../constants/colors.dart';
import '../../../helper/utils/size_config.dart';
import '../../../provider/common/bottom_provider.dart';
import '../../../widgets/custom_widgets/bottom_nav_bar/custom_bottom_nav_bar.dart';
import '../../../widgets/custom_widgets/loaders/loader.dart';
import '../../common_screen/no_internet_screen.dart';
import '../../common_screen/permission_screen/location_permission.dart';

class NannyMainScreen extends StatefulWidget {
  const NannyMainScreen({Key? key, required this.isAllocatedStatus})
      : super(key: key);
  final bool isAllocatedStatus;

  @override
  State<NannyMainScreen> createState() => _NannyMainScreenState();
}

class _NannyMainScreenState extends State<NannyMainScreen> {
  bool isLoad = true;
  bool isGranted = false;
  // late FlutterLocalNotificationsPlugin fltNotification;
  @override
  void initState() {
    // fltNotification = FlutterLocalNotificationsPlugin();
    checkPermissionStatus();
    // var androidDetails = const AndroidNotificationDetails("gotoz", "Loca");
    // var generalNotificationDetails = NotificationDetails(
    //   android: androidDetails,
    // );
    // FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
    //   // print foreground message here.
    //   print('Handling a foreground message ${message.messageId}');
    //   print('Notification Message: ${message.contentAvailable}');

    //   if (message.notification != null) {
    //     print('Message also contained a notification:');
    //     var android = const AndroidNotificationDetails("gotoz", "gotoz",
    //         playSound: true, importance: Importance.max);

    //     var platform = new NotificationDetails(
    //       android: android,
    //     );

    //     await fltNotification.show(
    //         0, "Demo instant notification", "Tap to do something", platform,
    //         payload: "Welcome to demo app");
    //   }
    // });

    super.initState();
  }

  void checkPermissionStatus() async {
    var status = await Permission.locationWhenInUse.status;
    if (status != PermissionStatus.granted) {
      isLoad = false;
    } else {
      isGranted = true;

      isLoad = false;
    }
    setState(() {});
  }

  Future<bool> showExitPopup(BuildContext context) async {
    return await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Exitccdcdcd App'),
            content: const Text('Do you want to exit an App?'),
            actions: [
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('No'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text('Yes'),
              ),
            ],
          ),
        ) ??
        false;
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    BottomProvider bottomProvider =
        Provider.of<BottomProvider>(context, listen: true);
    bottomProvider.isAllocatedStatus = widget.isAllocatedStatus;
    // InternetConnectivityProvider internetConnectivityProvider =
    //     Provider.of<InternetConnectivityProvider>(context, listen: true);

    return WillPopScope(
      onWillPop: () => bottomProvider.selectedBottomNavItem == 1
          ? bottomProvider.changeDetailsNavigation(
              bottomProvider.previousPageIndex, context)
          : showExitPopup(context),
      child: Provider.of<InternetConnectionStatus>(context) ==
              InternetConnectionStatus.disconnected
          ? const NoInternetScreen()
          : Scaffold(
              backgroundColor: CustomColor.backgroundColor,
              body:
                  // !internetConnectivityProvider.isNetworkAvailable
                  //     ? const NoInternetScreen()
                  //     :
                  isLoad
                      ? const Loader()
                      : !isGranted
                          ? LocationPermissionScreen(
                              nextScreen: NannyMainScreen(
                                  isAllocatedStatus: widget.isAllocatedStatus),
                            )
                          : bottomProvider
                              .pages[bottomProvider.selectedBottomNavItem],
              bottomNavigationBar: !isGranted
                  ? const SizedBox.shrink()
                  : Consumer<BottomProvider>(
                      builder: (context, bottomProvider, _) {
                      return bottomProvider.selectedBottomNavItem == 1
                          ? const SizedBox.shrink()
                          : CustomBottomNavigationBar(
                              bottomProvider: bottomProvider,
                              bottomList:
                                  bottomProvider.studentDetailsBottomItems,
                              selectedItem:
                                  bottomProvider.selectedBottomNavItem,
                            );
                    }),
            ),
    );
  }
}

class ShadowContainerIcon extends StatelessWidget {
  const ShadowContainerIcon({
    Key? key,
    required this.iconData,
    this.backgroundColor = Colors.white,
    this.iconColor = Colors.black,
    required this.onTap,
  }) : super(key: key);
  final IconData iconData;
  final Color backgroundColor;
  final Color iconColor;
  final Function onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
          horizontal: getProportionateScreenWidth(12),
          vertical: getProportionateScreenHeight(12)),
      width: 70,
      height: 48,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(
          getProportionateScreenWidth(12),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.06),
            blurRadius: 8,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: InkWell(
          onTap: () {
            onTap();
          },
          child: Icon(
            iconData,
            color: iconColor,
          )),
    );
  }
}
