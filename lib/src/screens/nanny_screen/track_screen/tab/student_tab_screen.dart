import 'package:flutter/material.dart';
import 'package:locus_school/src/screens/common_screen/no_records.dart';
import 'package:provider/provider.dart';

import '../../../../helper/utils/text.dart';
import '../../../../provider/nanny/track_provider.dart';
import '../../../../widgets/custom_widgets/loaders/loader.dart';
import '../../../../widgets/custom_widgets/tile/chat_tile.dart';

class StudentTab extends StatefulWidget {
  const StudentTab({super.key});

  @override
  State<StudentTab> createState() => _StudentTabState();
}

class _StudentTabState extends State<StudentTab> {
  @override
  void initState() {
    super.initState();
    TrackProvider trackProvider =
        Provider.of<TrackProvider>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      trackProvider.getStudentsDetails();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TrackProvider>(builder: (context, provider, _) {
      return provider.isStudentsLoad
          ? const Center(child: Loader())
          : provider.busDetailModel.studentDetail.isEmpty
              ? const NoRecordScreen()
              : ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.only(bottom: 100),
                  children: List.generate(
                    provider.busDetailModel.studentDetail.length,
                    (index) => ChatTileCard(
                      isImage: provider.busDetailModel.studentDetail[index]
                                  .imageUrl ==
                              "null"
                          ? false
                          : true,
                      imageUrl: provider
                          .busDetailModel.studentDetail[index].imageUrl
                          .toString(),
                      stopId:
                          provider.busDetailModel.studentDetail[index].stopId,
                      name: capitalizeOnlyFirstLetter(provider
                          .busDetailModel.studentDetail[index].studentName),
                      idNo: provider
                          .busDetailModel.studentDetail[index].studentId,
                      phoneNumber: provider
                          .busDetailModel.studentDetail[index].phoneNumber,
                    ),
                  ));
    });
  }
}
