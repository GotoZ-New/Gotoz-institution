import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/api_url.dart';
import '../../../helper/utils/size_config.dart';
import '../../../provider/nanny/nanny_provider.dart';
import '../../../widgets/custom_widgets/box/horizontal_box.dart';
import '../../../widgets/custom_widgets/box/vertical_box.dart';
import '../../common_screen/no_records.dart';

class StudentBusOutCard extends StatefulWidget {
  const StudentBusOutCard({
    Key? key,
  }) : super(key: key);

  @override
  State<StudentBusOutCard> createState() => _StudentBusOutCardState();
}

class _StudentBusOutCardState extends State<StudentBusOutCard> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Provider.of<NannyProvider>(context, listen: false)
          .studentBusinBusOutStatus("bus_out");
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<NannyProvider>(builder: (context, value, child) {
      return value.isDone
          ? const NoRecordScreen()
          : value.isLoad
              ? const Center(child: CircularProgressIndicator())
              : ListView.builder(
                  itemCount: value.studentbusInOutModel!.records.length,
                  itemBuilder: (BuildContext context, int index) {
                    return value.studentbusInOutModel!.records[index].status ==
                            "bus_out"
                        ? Padding(
                            padding: const EdgeInsets.only(
                                top: 12, right: 16, left: 16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Column(
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            child: SizedBox.fromSize(
                                                size: const Size.fromRadius(30),
                                                child: value
                                                            .studentbusInOutModel!
                                                            .records[index]
                                                            .isImage ==
                                                        true
                                                    ? Image.network(
                                                        APIUrl.imageBaseUrl +
                                                            value
                                                                .studentbusInOutModel!
                                                                .records[index]
                                                                .imageFilename
                                                                .toString(),
                                                        fit: BoxFit.cover,
                                                      )
                                                    : Image.asset(
                                                        "assets/images/profile/stud_3.jpg",
                                                        fit: BoxFit.cover,
                                                      ))),
                                        const HorizontalBox(width: 10),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(value.studentbusInOutModel!
                                                .records[index].studentName
                                                .toString()),
                                            const VerticalBox(height: 20),
                                            Row(
                                              children: [
                                                CircleAvatar(
                                                  backgroundColor: value
                                                              .studentbusInOutModel!
                                                              .records[index]
                                                              .status ==
                                                          "bus_in"
                                                      ? const Color.fromRGBO(
                                                          94, 173, 57, 1)
                                                      : Colors.red,
                                                  radius:
                                                      getProportionateScreenHeight(
                                                          5),
                                                ),
                                                const HorizontalBox(width: 8),
                                                const Text("Bus out"),
                                              ],
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                    const VerticalBox(height: 24),
                                    Divider(
                                      height: getProportionateScreenHeight(2),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          )
                        : const SizedBox.shrink();
                  });
    });
  }
}
