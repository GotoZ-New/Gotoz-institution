import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:locus_school/src/screens/common_screen/no_internet_screen.dart';
import 'package:provider/provider.dart';

import '../../../helper/utils/text.dart';
import '../../../provider/nanny/track_provider.dart';
import '../../../widgets/custom_widgets/app_bar.dart';
import '../../../widgets/custom_widgets/loaders/loader.dart';
import '../../../widgets/custom_widgets/text/title_text.dart';
import '../../../widgets/custom_widgets/tile/chat_tile.dart';
import '../../common_screen/no_records.dart';

class StudentListScreen extends StatefulWidget {
  const StudentListScreen({super.key});

  @override
  State<StudentListScreen> createState() => _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen> {
  @override
  Widget build(BuildContext context) {
    return Provider.of<InternetConnectionStatus>(context) ==
            InternetConnectionStatus.disconnected
        ? const NoInternetScreen()
        : Scaffold(
            appBar: appBarWithLeading("Student list", context, 0.5),
            body: FutureBuilder(
                future: Provider.of<TrackProvider>(context, listen: false)
                    .getStudentsDetailsList(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: Loader(),
                    );
                  } else {
                    if (snapshot.error != null) {
                      return const Center(
                        child: TitleTextWidget(title: "No Internet"),
                      );
                    } else {
                      return Consumer<TrackProvider>(
                          builder: (context, value, child) {
                        return value.busDetailModel.studentDetail.isEmpty
                            ? const NoRecordScreen()
                            : ListView(
                                shrinkWrap: true,
                                children: List.generate(
                                  value.busDetailModel.studentDetail.length,
                                  (index) => ChatTileCard(
                                    phoneNumber: value.busDetailModel
                                        .studentDetail[index].phoneNumber,
                                    isImage: value
                                                .busDetailModel
                                                .studentDetail[index]
                                                .imageUrl ==
                                            "null"
                                        ? false
                                        : true,
                                    imageUrl: value.busDetailModel
                                        .studentDetail[index].imageUrl,
                                    stopId: value.busDetailModel
                                        .studentDetail[index].stopId,
                                    name: capitalizeOnlyFirstLetter(value
                                        .busDetailModel
                                        .studentDetail[index]
                                        .studentName),
                                    idNo: value.busDetailModel
                                        .studentDetail[index].studentId,
                                  ),
                                ));
                      });
                    }
                  }
                }));
  }
}
