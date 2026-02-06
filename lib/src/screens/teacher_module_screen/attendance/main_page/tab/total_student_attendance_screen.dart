import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../helper/utils/date_time_format.dart';
import '../../../../../helper/utils/size_config.dart';
import '../../../../../provider/teacher_provider/teacher_main_provider.dart';
import '../../../../../widgets/custom_widgets/box/horizontal_box.dart';
import '../../../../../widgets/custom_widgets/box/vertical_box.dart';
import '../../../../../widgets/custom_widgets/shimmer/shimmer.dart';
import '../../../../../widgets/custom_widgets/text/title_text.dart';
import '../../../../common_screen/no_records.dart';
import '../student_card.dart';
import '../student_details.dart';

class TotalStudentAttendance extends StatefulWidget {
  const TotalStudentAttendance(
      {Key? key,
      required this.dateId,
      required this.index,
      this.isLive = false})
      : super(key: key);
  final int dateId;
  final int index;
  final bool isLive;
  @override
  State<TotalStudentAttendance> createState() => _TotalStudentAttendanceState();
}

class _TotalStudentAttendanceState extends State<TotalStudentAttendance> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: Provider.of<TeacherMainProvider>(context, listen: false)
            .getSpecificDateStudentHistory(widget.dateId),
        builder: (context, dataSnapshot) {
          if (dataSnapshot.connectionState == ConnectionState.waiting) {
            return attendanceAllShimmerView(context);
          } else {
            if (dataSnapshot.error != null) {
              return const Center(
                child: Text('An error occured'),
              );
            } else {
              return Consumer<TeacherMainProvider>(
                builder: (context, pro, child) => pro.numberOfSent!.isEmpty
                    ? const NoRecordScreen()
                    : Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ListView.separated(
                          separatorBuilder: (context, i) => const Divider(),
                          itemCount: pro.numberOfSent!.length,
                          itemBuilder: (context, i) => Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              i == 0
                                  ? TitleTextWidget(
                                      title:
                                          "Total-${(pro.numberOfSent!.length).toString()}")
                                  : const SizedBox.shrink(),
                              InkWell(
                                onTap: pro.attendanceHistoryModel!
                                        .records[widget.index].numberOfAbsent
                                        .contains(pro.numberOfSent![i].id)
                                    ? () {}
                                    : () {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    StudentDetails(
                                                      institutionId: pro
                                                          .attendanceHistoryModel!
                                                          .records[widget.index]
                                                          .institutionId
                                                          .toString(),
                                                      isLive: widget.isLive,
                                                      numberOfSent:
                                                          pro.numberOfSent![i],
                                                      date: dateTimeFormat(
                                                          pro
                                                              .studentAttendanceDetailModel!
                                                              .records[0]
                                                              .updatedAt
                                                              .toString(),
                                                          "yyyy-MM-dd"),
                                                      attendanceDate:
                                                          dateTimeFormat(
                                                              pro
                                                                  .studentAttendanceDetailModel!
                                                                  .records[0]
                                                                  .updatedAt
                                                                  .toString(),
                                                              "dd-MMM-yyyy"),
                                                    )));
                                      },
                                child: StudentCard(
                                  isImage: true,
                                  studentImage:
                                      pro.numberOfSent![i].imageFilename,
                                  studentName: pro.numberOfSent![i].studentName
                                      .toString(),
                                  isAbsent: pro.attendanceHistoryModel!
                                      .records[widget.index].numberOfAbsent
                                      .contains(pro.numberOfSent![i].id),
                                  isAttendance: true,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
              );
            }
          }
        });
  }
}

Shimmer attendanceAllShimmerView(BuildContext context) {
  SizeConfig().init(context);

  return Shimmer.fromColors(
      child: ListView.builder(
        itemCount: 10,
        physics: const BouncingScrollPhysics(),
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: getProportionateScreenHeight(50),
                  width: getProportionateScreenWidth(50),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white),
                ),
                const HorizontalBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const VerticalBox(height: 10),
                    Container(
                      height: getProportionateScreenHeight(10),
                      width: getProportionateScreenWidth(41),
                      color: Colors.white,
                    ),
                    const VerticalBox(height: 12),
                    Container(
                      height: getProportionateScreenHeight(10),
                      width: getProportionateScreenWidth(250),
                      color: Colors.white,
                    )
                  ],
                )
              ],
            ),
          );
        },
      ),
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!);
}
