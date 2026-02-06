import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:locus_school/src/screens/common_screen/no_internet_screen.dart';
import 'package:provider/provider.dart';

import '../../../../api/model/complete_attendance_model.dart';
import '../../../../constants/api_url.dart';
import '../../../../constants/colors.dart';
import '../../../../constants/text_style.dart';
import '../../../../helper/utils/date_time_format.dart';
import '../../../../provider/teacher_provider/teacher_main_provider.dart';
import '../../../../widgets/custom_widgets/box/horizontal_box.dart';
import '../../../../widgets/custom_widgets/box/vertical_box.dart';
import '../../../../widgets/custom_widgets/loaders/loader.dart';
import '../../../../widgets/custom_widgets/text/title_text.dart';
import '../../attendance/main_page/custome_in_out_details.dart';

class LiveAttendanceStudent extends StatelessWidget {
  const LiveAttendanceStudent({
    Key? key,
    required this.date,
    this.isLive = false,
    required this.institutionId,
    required this.studentId,
    required this.record,
  }) : super(key: key);
  final String date;
  final String institutionId;
  final String studentId;
  final bool isLive;
  final Record record;
  @override
  Widget build(BuildContext context) {
    return Provider.of<InternetConnectionStatus>(context) ==
            InternetConnectionStatus.disconnected
        ? const NoInternetScreen()
        : Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              bottom: PreferredSize(
                child: Container(
                  color: const Color.fromARGB(15, 225, 226, 226),
                  height: 6.0,
                ),
                preferredSize: const Size.fromHeight(4.0),
              ),
              elevation: 0.18,
              backgroundColor: Colors.white,
              leading: InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(
                  Icons.arrow_back,
                  color: CustomColor.buttonBackground,
                ),
              ),
              title: Text(
                date,
                style: TextStyle(color: CustomColor.buttonBackground),
              ),
            ),
            body: Padding(
              padding: const EdgeInsets.only(right: 16, left: 16),
              child: Column(
                children: [
                  const VerticalBox(height: 12),
                  FutureBuilder(
                    future: context
                        .read<TeacherMainProvider>()
                        .getStudentLiveAttendanceDetails(
                          institutionId,
                          record.id,
                        ),
                    builder: (context, dataSnapshot) {
                      if (dataSnapshot.connectionState ==
                          ConnectionState.waiting) {
                        return const Center(child: Loader());
                      } else {
                        if (dataSnapshot.error != null) {
                          return const Center(child: Text('An error occured'));
                        } else {
                          return Consumer<TeacherMainProvider>(
                            builder: (context, pro, _) {
                              return Column(
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: SizedBox.fromSize(
                                          size: const Size.fromRadius(30),
                                          child: CachedNetworkImage(
                                            imageUrl:
                                                APIUrl.imageBaseUrl +
                                                record.imageFilename.toString(),
                                            imageBuilder:
                                                (
                                                  context,
                                                  imageProvider,
                                                ) => Container(
                                                  decoration: BoxDecoration(
                                                    // shape: BoxShape.circle,
                                                    image: DecorationImage(
                                                      image: imageProvider,
                                                      fit: BoxFit.fill,
                                                    ),
                                                  ),
                                                ),
                                            placeholder: (context, url) =>
                                                const SizedBox(
                                                  height: 42,
                                                  width: 42,
                                                  child:
                                                      CircularProgressIndicator(
                                                        color: Colors.grey,
                                                      ),
                                                ),
                                            errorWidget:
                                                (context, url, error) => Center(
                                                  child: SizedBox(
                                                    child: Image.asset(
                                                      "assets/icons/default_image.png",
                                                    ),
                                                  ),
                                                ),
                                          ),
                                        ),
                                      ),
                                      const HorizontalBox(width: 10),
                                      // record.imageFilename.toString()
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const VerticalBox(height: 5),
                                          Text(record.studentName),
                                          const VerticalBox(height: 20),
                                          const HorizontalBox(width: 8),
                                          Text(
                                            record.studentId,
                                            style: subTitleStyle(),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  const VerticalBox(height: 20),
                                  isLive
                                      ? const SizedBox.shrink()
                                      : const TitleTextWidget(
                                          title: "No live data found",
                                        ),
                                  !isLive
                                      ? const SizedBox.shrink()
                                      : CustomInOutDetails(
                                          inTime:
                                              (pro.reached_at_school == null)
                                              ? ""
                                              : "Bus In - ${dateTimeFormat(pro.onboard.toString(), "hh:mm aa")}",
                                          outTime:
                                              (pro.reached_at_school == null)
                                              ? ""
                                              : "Bus Out -${(pro.reached_at_school == null) ? "" : dateTimeFormat(pro.reached_at_school.toString(), "hh:mm aa")}",
                                        ),
                                  const VerticalBox(height: 25),
                                  !isLive
                                      ? const SizedBox.shrink()
                                      : CustomInOutDetails(
                                          inTime: (pro.class_in == null)
                                              ? ""
                                              : "Class In - ${(pro.class_in.toString() == "") || (pro.class_in.toString() == null) ? "" : dateTimeFormat(pro.class_in.toString(), "hh:mm aa")}",
                                          outTime: (pro.class_out == null)
                                              ? ""
                                              : "Class Out -${(pro.class_out.toString() == "") || (pro.depart_from_school.toString() == null) ? "" : dateTimeFormat(pro.class_out.toString(), "hh:mm aa")}",
                                        ),
                                  const VerticalBox(height: 25),
                                  !isLive
                                      ? const SizedBox.shrink()
                                      : CustomInOutDetails(
                                          inTime: pro.depart_from_school == null
                                              ? ""
                                              : "Bus In -${(pro.depart_from_school.toString() == "") || (pro.depart_from_school.toString() == null) ? "" : dateTimeFormat(pro.depart_from_school.toString(), "hh:mm aa")}",
                                          outTime: "",
                                        ),
                                ],
                              );
                            },
                          );
                        }
                      }
                    },
                  ),
                ],
              ),
            ),
          );
  }
}
