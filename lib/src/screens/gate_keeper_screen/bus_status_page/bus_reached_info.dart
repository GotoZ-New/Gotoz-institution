import 'package:flutter/material.dart';
import '../../../constants/colors.dart';

import '../../../constants/text_style.dart';
import '../../../helper/utils/size_config.dart';
import '../../../widgets/custom_widgets/box/horizontal_box.dart';
import 'bus_info_detail_text.dart';

class BusInfoCard extends StatelessWidget {
  const BusInfoCard(
      {Key? key,
      required this.busNoInformation,
      required this.busDriverInformation,
      required this.statusColor,
      required this.statusicon,
      required this.status})
      : super(key: key);
  final String busNoInformation;
  final String busDriverInformation;
  final Color statusColor;
  final IconData statusicon;
  final String status;
  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Padding(
      padding: EdgeInsets.only(
          right: 16, left: 16, bottom: getProportionateScreenHeight(16)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: CustomColor.backgroundColor,
          boxShadow: const [
            BoxShadow(
              color: Color.fromRGBO(5, 31, 50, 0.08),
              blurRadius: 15.0,
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.only(
              right: getProportionateScreenWidth(16),
              left: getProportionateScreenWidth(16),
              top: getProportionateScreenHeight(23),
              bottom: getProportionateScreenHeight(31)),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      const BusInfoDetails(busInfoDetails: "Bus No:"),
                      const HorizontalBox(width: 20),
                      Expanded(
                        flex: 2,
                        child: Text(busNoInformation,
                            style: subTitleStyle().copyWith(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: const Color.fromRGBO(5, 31, 50, 1))),
                      ),
                    ]),
                    SizedBox(
                      height: getProportionateScreenHeight(16),
                    ),
                    Row(children: [
                      const BusInfoDetails(busInfoDetails: "Driver:"),
                      const HorizontalBox(width: 20),
                      Expanded(
                        flex: 2,
                        child: Text(busDriverInformation,
                            style: subTitleStyle().copyWith(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: const Color.fromRGBO(5, 31, 50, 1))),
                      ),
                    ])
                  ],
                ),
              ),
              Column(
                children: [
                  CircleAvatar(
                    radius: getProportionateScreenHeight(15),
                    backgroundColor: statusColor,
                    child: Center(
                        child: Icon(
                      statusicon,
                      color: CustomColor.backgroundColor,
                      size: getProportionateScreenHeight(18),
                    )),
                  ),
                  SizedBox(
                    height: getProportionateScreenHeight(16),
                  ),
                  Text(status,
                      style: subTitleStyle().copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: const Color.fromRGBO(5, 31, 50, 1))),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
