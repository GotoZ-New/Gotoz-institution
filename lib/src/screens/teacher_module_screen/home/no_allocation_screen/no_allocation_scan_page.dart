import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:locus_school/src/screens/common_screen/no_internet_screen.dart';
import 'package:provider/provider.dart';

import '../../../../constants/colors.dart';
import '../../../../constants/text_style.dart';
import '../../../../helper/utils/camera_permission.dart';
import '../../../../helper/utils/size_config.dart';
import '../../../../widgets/custom_widgets/box/vertical_box.dart';
import 'searchable_field.dart';

class NoAllocationScanPage extends StatefulWidget {
  const NoAllocationScanPage({Key? key}) : super(key: key);

  @override
  State<NoAllocationScanPage> createState() => _NoAllocationScanPageState();
}

class _NoAllocationScanPageState extends State<NoAllocationScanPage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Provider.of<InternetConnectionStatus>(context) ==
                InternetConnectionStatus.disconnected
            ? const NoInternetScreen()
            : DefaultTabController(
                length: 2,
                child: SafeArea(
                  child: Scaffold(
                      backgroundColor: Colors.white,
                      body: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            margin: const EdgeInsets.fromLTRB(18, 4, 18, 0),
                            decoration: BoxDecoration(
                              boxShadow: const [
                                BoxShadow(
                                  color: Color.fromRGBO(5, 31, 50, 0.08),
                                  blurRadius: 15.0,
                                  spreadRadius: 5.0,
                                  offset: Offset(
                                    5.0,
                                    5.0,
                                  ),
                                )
                              ],
                              borderRadius: BorderRadius.circular(12),
                              color: const Color.fromRGBO(5, 31, 50, 0.05),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(3.0),
                              child: Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15.0)),
                                child: TabBar(
                                  overlayColor:
                                      MaterialStateProperty.all<Color>(
                                          Colors.transparent),
                                  indicator: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color:
                                        const Color.fromRGBO(255, 255, 255, 1),
                                  ),
                                  labelColor:
                                      const Color.fromRGBO(5, 31, 50, 1),
                                  unselectedLabelColor:
                                      const Color.fromRGBO(5, 31, 50, 0.4),
                                  tabs: const [
                                    Tab(
                                      child: Text("Class In",
                                          style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w700)),
                                    ),
                                    Tab(
                                      child: Text("Class Out",
                                          style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w700)),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const Expanded(
                            child: TabBarView(
                                physics: NeverScrollableScrollPhysics(),
                                children: [
                                  ScanButton(
                                    isClassIn: true,
                                  ),
                                  ScanButton(
                                    isClassIn: false,
                                  )
                                ]),
                          )
                        ],
                      )),
                ),
              ));
  }
}

class ScanButton extends StatelessWidget {
  const ScanButton({
    Key? key,
    required this.isClassIn,
  }) : super(key: key);
  final bool isClassIn;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: Colors.white,
      ),
      child: ListView(
        shrinkWrap: true,
        children: [
          const VerticalBox(height: 50),
          Center(
            child: Text("Tap to scan QR code",
                style: subTitleStyle().copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: CustomColor.buttonBackground)),
          ),
          Container(
            padding: EdgeInsets.symmetric(
                vertical: getProportionateScreenHeight(30),
                horizontal: getProportionateScreenWidth(30)),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
            child: Container(
              padding: EdgeInsets.symmetric(
                  vertical: getProportionateScreenHeight(30),
                  horizontal: getProportionateScreenWidth(30)),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: Container(
                padding: EdgeInsets.symmetric(
                    vertical: getProportionateScreenHeight(30),
                    horizontal: getProportionateScreenWidth(30)),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  // border:
                  //     Border.all(color: const Color.fromRGBO(0, 0, 0, 0.08))
                ),
                child: InkWell(
                  onTap: () {
                    CameraPermission().requestCameraPermission(
                        context,
                        NoAllocationDropDownSearchableField(
                            isClassin: isClassIn));
                    // Navigator.push(
                    //     context,
                    //     MaterialPageRoute(
                    //         builder: (context) =>
                    //              NoAllocationDropDownSearchableField(isClassin:isClassIn)));
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                        vertical: getProportionateScreenHeight(60),
                        horizontal: getProportionateScreenWidth(60)),
                    decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color.fromRGBO(255, 207, 47, 1)),
                    child: Text(
                      "ID\nScan",
                      style: headingTextStyle().copyWith(fontSize: 20),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const VerticalBox(height: 16),
        ],
      ),
    );
  }
}
