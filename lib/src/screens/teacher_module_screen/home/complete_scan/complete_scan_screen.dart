import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:intl/intl.dart';
import 'package:locus_school/src/screens/common_screen/no_internet_screen.dart';
import 'package:locus_school/src/screens/common_screen/no_records.dart';
import 'package:provider/provider.dart';

import '../../../../helper/utils/size_config.dart';
import '../../../../provider/attendance/teacher_scan_provider.dart';
import '../../../../widgets/custom_widgets/button/custom_button.dart';
import '../../../../widgets/custom_widgets/text/title_text.dart';
import '../../attendance/main_page/student_card.dart';

class CompleteScanScreen extends StatefulWidget {
  const CompleteScanScreen(
      {super.key,
      this.isClassIn = true,
      required this.classNumber,
      required this.classId});
  final bool isClassIn;
  final String classNumber;
  final String classId;

  @override
  State<CompleteScanScreen> createState() => _CompleteScanScreenState();
}

class _CompleteScanScreenState extends State<CompleteScanScreen> {
  late String currentDate;
  @override
  void initState() {
    super.initState();
    getCurrentDate();
  }

  getCurrentDate() {
    DateTime now = DateTime.now();
    String formattedDate = DateFormat('dd-MMM-yyyy').format(now);
    currentDate = formattedDate.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Provider.of<InternetConnectionStatus>(context) ==
            InternetConnectionStatus.disconnected
        ? const NoInternetScreen()
        : Scaffold(
            appBar: AppBar(
              toolbarHeight: 60,
              title: Text("Attendance - $currentDate"),
              elevation: 0.5,
            ),
            bottomNavigationBar: Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 16.0),
              child: SizedBox(
                  height: getProportionateScreenHeight(60),
                  child:
                      Consumer<TeacherScanProvider>(builder: (context, pro, _) {
                    return pro.completeAttendanceModel == null ||
                            pro.completeAttendanceModel!.records.isEmpty
                        ? const SizedBox.shrink()
                        : CustomButton(
                            onTap: () {
                              pro.postCompletedStudentDetails(
                                  widget.isClassIn ? "class-in" : "class-out",
                                  context,
                                  widget.classId);
                            },
                            label: "Confirm",
                            isEnabled: true,
                            verticalPadding: 12,
                            width: MediaQuery.of(context).size.width);
                  })),
            ),
            body: FutureBuilder(
                future: Provider.of<TeacherScanProvider>(context, listen: false)
                    .getCompletedStudentDetails(
                        classNumber: widget.classNumber),
                builder: (context, dataSnapshot) {
                  if (dataSnapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  } else {
                    if (dataSnapshot.error != null) {
                      return const Center(
                        child: Text('An error occured'),
                      );
                    } else {
                      return Consumer<TeacherScanProvider>(
                        builder: (context, pro, child) => Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: pro.completeAttendanceModel!.records.isEmpty
                              ? const NoRecordScreen()
                              : ListView.builder(
                                  itemCount: pro
                                      .completeAttendanceModel!.records.length,
                                  itemBuilder: (context, i) => Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      i == 0
                                          ? TitleTextWidget(
                                              title:
                                                  "Total-${pro.completeAttendanceModel!.records.length}")
                                          : const SizedBox.shrink(),
                                      StudentCard(
                                        isImage: pro.completeAttendanceModel!
                                            .records[i].isImage,
                                        studentImage: pro
                                            .completeAttendanceModel!
                                            .records[i]
                                            .imageFilename,
                                        studentName: pro
                                            .completeAttendanceModel!
                                            .records[i]
                                            .studentName,
                                        isAbsent: pro
                                                    .completeAttendanceModel!
                                                    .records[i]
                                                    .classAttendance ==
                                                "present"
                                            ? false
                                            : pro
                                                        .completeAttendanceModel!
                                                        .records[i]
                                                        .classAttendance ==
                                                    null
                                                ? true
                                                : true,
                                        isNav: false,
                                      ),
                                    ],
                                  ),
                                ),
                        ),
                      );
                    }
                  }
                }));
  }
}
