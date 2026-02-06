import 'package:flutter/material.dart';
import 'package:locus_school/src/screens/teacher_module_screen/home/scan/allocated_teacher_scan_screen.dart';
import 'package:provider/provider.dart';

import '../../../constants/colors.dart';
import '../../../constants/text_style.dart';
import '../../../helper/utils/camera_permission.dart';
import '../../../helper/utils/size_config.dart';
import '../../../provider/teacher_provider/teacher_main_provider.dart';
import '../../../widgets/custom_widgets/box/vertical_box.dart';
import '../../../widgets/custom_widgets/shimmer/shimmer.dart';
import '../../../widgets/custom_widgets/text/title_text.dart';
import 'today_attendance.dart';

class AllocatedHomeScreen extends StatelessWidget {
  const AllocatedHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return ColoredBox(
      color: CustomColor.backgroundColor,
      child: ListView(
        physics: const ClampingScrollPhysics(),
        shrinkWrap: true,
        children: [
          FutureBuilder(
              future: Provider.of<TeacherMainProvider>(context, listen: false)
                  .getCompletedStudentDetails(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return SizedBox(
                      height: 150,
                      child: Shimmer.fromColors(
                          child: Padding(
                            padding: EdgeInsets.only(
                                right: 16,
                                left: 16,
                                bottom: getProportionateScreenHeight(16),
                                top: getProportionateScreenHeight(20)),
                            child: Container(
                              height: getProportionateScreenHeight(126),
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: Colors.white,
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color.fromRGBO(5, 31, 50, 0.08),
                                    blurRadius: 15.0,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          baseColor: Colors.grey[300]!,
                          highlightColor: Colors.grey[100]!));
                } else {
                  if (snapshot.error != null) {
                    return const TitleTextWidget(title: "Something went wrong");
                  } else {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 0),
                      child: Container(
                        padding: const EdgeInsets.only(
                          bottom: 23,
                        ),
                        decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(30),
                                bottomRight: Radius.circular(30))),
                        child: const TodayAttendanceCard(),
                      ),
                    );
                  }
                }
              }),
          Container(
            margin: const EdgeInsets.only(top: 16),
            padding: const EdgeInsets.only(top: 24),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30), topRight: Radius.circular(30)),
            ),
            child: Container(
              margin: const EdgeInsets.fromLTRB(18, 4, 18, 0),
              decoration: BoxDecoration(
                boxShadow: const [],
                borderRadius: BorderRadius.circular(10),
                color: const Color.fromRGBO(5, 31, 50, 0.05),
              ),
              child: Padding(
                padding: const EdgeInsets.all(3.0),
                child: TabBar(
                  indicator: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: const Color.fromRGBO(255, 255, 255, 1),
                  ),
                  labelColor: const Color.fromRGBO(5, 31, 50, 1),
                  unselectedLabelColor: const Color.fromRGBO(5, 31, 50, 0.4),
                  tabs: const [
                    Tab(
                      child: Text(
                        "Class In",
                        style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w700),
                      ),
                    ),
                    Tab(
                      child: Text(
                        "Class Out",
                        style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            height: getProportionateScreenHeight(400),
            child: const TabBarView(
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
      ),
    );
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
      padding: const EdgeInsets.only(bottom: 10),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
        color: Colors.white,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 16),
            child: Center(
              child: Text("Tap to scan QR code",
                  style: subTitleStyle().copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: CustomColor.buttonBackground)),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(
                vertical: getProportionateScreenHeight(20),
                horizontal: getProportionateScreenWidth(20)),
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: Border.all(color: const Color.fromRGBO(0, 0, 0, 0.08))),
            child: Container(
              padding: EdgeInsets.symmetric(
                  vertical: getProportionateScreenHeight(20),
                  horizontal: getProportionateScreenWidth(20)),
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  border:
                      Border.all(color: const Color.fromRGBO(0, 0, 0, 0.08))),
              child: Container(
                padding: EdgeInsets.symmetric(
                    vertical: getProportionateScreenHeight(20),
                    horizontal: getProportionateScreenWidth(20)),
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    border:
                        Border.all(color: const Color.fromRGBO(0, 0, 0, 0.08))),
                child: InkWell(
                  onTap: () {
                    CameraPermission().requestCameraPermission(
                        context,
                        AllocatedTeacherScanScreen(
                          absent: context
                                      .read<TeacherMainProvider>()
                                      .completeAttendanceModel ==
                                  null
                              ? 0
                              : context
                                  .read<TeacherMainProvider>()
                                  .completeAttendanceModel!
                                  .records
                                  .length,
                          isClassin: isClassIn,
                          present: context
                              .read<TeacherMainProvider>()
                              .presentStudentIdList
                              .length,
                        )
                        // TeacherSearchField(
                        //   isClassin: isClassIn,
                        // absent: context
                        //             .read<TeacherMainProvider>()
                        //             .completeAttendanceModel ==
                        //         null
                        //     ? 0
                        //     : context
                        //         .read<TeacherMainProvider>()
                        //         .completeAttendanceModel!
                        //         .records
                        //         .length,
                        // present: context
                        //     .read<TeacherMainProvider>()
                        //     .presentStudentIdList
                        //     .length,
                        //   // absent:  context
                        //   //       .read<TeacherMainProvider>()
                        //   //       .completeAttendanceModel!
                        //   //       .records
                        //   //       .length,
                        // )

                        );
                    // Navigator.push(context,
                    //  MaterialPageRoute(builder:
                    //   (context)=>TeacherSearchField(isClassin:isClassIn)));
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                        vertical: getProportionateScreenHeight(40),
                        horizontal: getProportionateScreenWidth(40)),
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
