import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../helper/utils/size_config.dart';
import '../../../../provider/nanny/nanny_provider.dart';
import '../../../../widgets/custom_widgets/box/vertical_box.dart';
import '../../../../widgets/custom_widgets/text/sub_title_text.dart';
import '../../home_screen/home_screen.dart';

class NoTrackScrollSheet extends StatelessWidget {
  const NoTrackScrollSheet({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return (context.read<NannyProvider>().nannyModel == null ||
            context.read<NannyProvider>().nannyModel!.records.isEmpty)
        ? const LogoutScreen()
        : DraggableScrollableSheet(
            initialChildSize: 0.5,
            maxChildSize: 0.8,
            minChildSize: 0.5,
            builder: (BuildContext context, myscrollController) {
              return Container(
                width: MediaQuery.of(context).size.width,
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20)),
                    color: Colors.white),
                child: Padding(
                    padding: const EdgeInsets.all(40.0),
                    child: context
                                .read<NannyProvider>()
                                .nannyModel!
                                .records[0]
                                .isAllocated ==
                            false
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/empty_space_image/empty_track.png",
                                height: getProportionateScreenHeight(91),
                              ),
                              const VerticalBox(height: 24),
                              const SubTitleWidget(
                                label:
                                    "You are not assigned for any route today.\nPlease contact your admin",
                                textAlign: TextAlign.center,
                              ),
                            ],
                          )
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/empty_space_image/trip_not_start.png",
                                height: getProportionateScreenHeight(91),
                              ),
                              const VerticalBox(height: 24),
                              const SubTitleWidget(
                                fontSize: 20,
                                label:
                                    "Your trip has not started yet.\nStart your trip to access maps",
                                textAlign: TextAlign.center,
                              ),
                            ],
                          )),
              );
            });
  }
}
