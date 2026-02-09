import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../constants/text_style.dart';
import '../../../../helper/utils/text.dart';
import '../../../../provider/nanny/nanny_provider.dart';
import '../../../../provider/nanny/track_provider.dart';
import '../../../../widgets/custom_widgets/box/horizontal_box.dart';
import '../../../../widgets/custom_widgets/box/vertical_box.dart';
import '../../../../widgets/custom_widgets/container/image_curve_container.dart';
import '../../../../widgets/custom_widgets/loaders/loader.dart';
import '../../../../widgets/custom_widgets/text/sub_title_text.dart';
import '../../../../widgets/custom_widgets/text/title_text.dart';

class StatusScreen extends StatefulWidget {
  const StatusScreen({
    Key? key,
  }) : super(key: key);

  @override
  State<StatusScreen> createState() => _StatusScreenState();
}

class _StatusScreenState extends State<StatusScreen> {
  @override
  void initState() {
    TrackProvider trackProvider =
        Provider.of<TrackProvider>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      trackProvider.getDriverDetails(context);
    });
    super.initState();
  }

  loadData() async {}

  @override
  Widget build(BuildContext context) {
    return Consumer<TrackProvider>(builder: (context, provider, _) {
      return provider.isRouteLoad
          ? const Loader()
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: ListView(
                shrinkWrap: true,
                children: [
                  Consumer<TrackProvider>(builder: (context, provider, _) {
                    print("stopDetailModel: ${provider.stopDetailModel}");
                    print("noNextLocation: ${context.read<NannyProvider>().noNextLocation}");
                    print("nextStopLocationAddress: ${provider.nextStopLocationAddress}");
                    return provider.stopDetailModel.isEmpty
                        ? const SizedBox.shrink()
                        : (context.read<NannyProvider>().noNextLocation ||
                                provider.nextStopLocationAddress.toString() ==
                                    null.toString())
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  TitleTextWidget(
                                    title: "Next stop :",
                                    textColor: Color.fromRGBO(81, 99, 112, 1),
                                  ),
                                  VerticalBox(height: 6),
                                  SubTitleWidget(label: "No Next Stop")
                                ],
                              )
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // ElevatedButton(
                                  //     onPressed: () {
                                  //       Navigator.push(
                                  //           context,
                                  //           MaterialPageRoute(
                                  //               builder: (context) =>
                                  //                   testWidget()));
                                  //     },
                                  //     child: const Text("test")),
                                  const TitleTextWidget(
                                    title: "Next stop :",
                                    textColor: Color.fromRGBO(81, 99, 112, 1),
                                  ),
                                  const VerticalBox(height: 6),
                                  provider.nextStopLocationAddress.toString() ==
                                          null.toString()
                                      ? const SizedBox.shrink()
                                      : TitleTextWidget(
                                          title: provider
                                                      .nextStopLocationName ==
                                                  null
                                              ? ""
                                              : capitalizeOnlyFirstLetter(
                                                  provider.nextStopLocationName
                                                      .toString()),
                                          textColor: const Color.fromRGBO(
                                              81, 99, 112, 1)),
                                  const VerticalBox(height: 6),
                                  provider.nextStopLocationAddress.toString() ==
                                          null.toString()
                                      ? const SizedBox.shrink()
                                      : Text(
                                          provider.nextStopLocationAddress
                                              .toString(),
                                          style: subTitleStyle().copyWith(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w400,
                                              color: const Color.fromRGBO(
                                                  5, 31, 50, 0.4)),
                                        ),
                                  const VerticalBox(height: 6),
                                  provider.nextStopLocationAddress.toString() ==
                                          null.toString()
                                      ? const SizedBox.shrink()
                                      : TitleTextWidget(
                                          title:
                                              "${provider.nextStopLocationStudentCount} students",
                                          fontSize: 16,
                                          textColor: const Color.fromRGBO(
                                              5, 31, 50, 0.6)),
                                ],
                              );
                  }),
                  const VerticalBox(height: 12),
                  const TitleTextWidget(
                    title: "Driver info ",
                  ),
                  const VerticalBox(height: 12),
                  Row(
                    children: [
                      context.read<NannyProvider>().driverImageUrl == null
                          ? const ImageCurveContainer(
                              borderRadius: 8,
                              imageRadius: 32,
                              imageUrl: "assets/images/profile/driver.jpg")
                          : NetworkImageCurveContainer(
                              borderRadius: 8,
                              imageRadius: 32,
                              imageUrl: context
                                  .read<NannyProvider>()
                                  .driverImageUrl
                                  .toString()),
                      const HorizontalBox(width: 8),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TitleTextWidget(
                            title: provider.busDetailModel.driverName,
                            fontSize: 16,
                          ),
                          const SubTitleWidget(
                            label: "Driver",
                            fontSize: 14,
                          )
                        ],
                      ),
                    ],
                  )
                ],
              ),
            );
    });
  }
}
