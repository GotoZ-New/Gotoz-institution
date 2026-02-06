import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../constants/colors.dart';
import '../../../../provider/nanny/track_provider.dart';
import '../../../../widgets/custom_widgets/box/horizontal_box.dart';
import '../../../../widgets/custom_widgets/box/vertical_box.dart';
import '../../../../widgets/custom_widgets/loaders/loader.dart';
import '../../../../widgets/custom_widgets/text/sub_title_text.dart';
import '../../../../widgets/custom_widgets/text/title_text.dart';

class RouteScreen extends StatefulWidget {
  const RouteScreen({
    Key? key,
  }) : super(key: key);

  @override
  State<RouteScreen> createState() => _RouteScreenState();
}

class _RouteScreenState extends State<RouteScreen> {
  @override
  void initState() {
    TrackProvider trackProvider =
        Provider.of<TrackProvider>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      trackProvider.getRouteDetails(context);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TrackProvider>(
      builder: (context, value, child) {
        return value.isRouteLoad
            ? const Loader()
            : ListView.builder(
                padding: const EdgeInsets.only(bottom: 100),
                itemCount: value.stopDetailModel.length,
                itemBuilder: (context, index) {
                  var list = value.isRouteReversed
                      ? value.stopDetailModel.reversed.toList()
                      : value.stopDetailModel;
                  return (index == 0 || index == list.length - 1)
                      ? Column(
                          children: [
                            StopTile(
                              studentCount: list[index].studentCount.toString(),
                              isEnable: value.stopCounts.contains(int.parse(
                                      value.stopDetailModel[index].stopId))
                                  ? true
                                  : false,
                              iconData: index == 0
                                  ? Icons.home_rounded
                                  : Icons.location_on,
                              title: index == 0
                                  ? value.isRouteReversed
                                      ? "Drop"
                                      : "Pick Up "
                                  : "Last Stop",
                              address: list[index].address.toString(),
                            ),
                            index == list.length - 1
                                ? const SizedBox(
                                    height: 20,
                                  )
                                : const SizedBox.shrink()
                          ],
                        )
                      : StopTile(
                          studentCount: list[index].studentCount.toString(),
                          isEnable: value.stopCounts.contains(int.parse(
                                  value.stopDetailModel[index].stopId))
                              ? true
                              : false,
                          iconData: Icons.location_on,
                          title: value.isRouteReversed ? "Drop" : "Pick Up ",
                          address: list[index].address.toString(),
                        );
                });
      },
    );
  }
}

class StopTile extends StatelessWidget {
  const StopTile({
    Key? key,
    required this.iconData,
    this.isEnable = false,
    this.title = "Pick Up",
    required this.address,
    required this.studentCount,
  }) : super(key: key);
  final IconData iconData;
  final bool isEnable;
  final String title;
  final String address;
  final String studentCount;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isEnable
                  ? CustomColor.buttonBackground
                  : CustomColor.textFieldBorderColor,
            ),
            padding: const EdgeInsets.all(5),
            child: Icon(
              iconData,
              color: isEnable ? CustomColor.yellowColor : Colors.white,
            ),
          ),
          const HorizontalBox(width: 16),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TitleTextWidget(title: title),
                const VerticalBox(height: 6),
                SubTitleWidget(label: address),
                const VerticalBox(height: 6),
                TitleTextWidget(
                    title: int.parse(studentCount) < 2
                        ? "$studentCount student"
                        : "$studentCount students",
                    fontSize: 16,
                    textColor: const Color.fromRGBO(81, 99, 112, 1)),
              ],
            ),
          )
        ],
      ),
    );
  }
}
