import 'package:flutter/material.dart';

import '../../../constants/text_style.dart';

class BusInfoDetails extends StatelessWidget {
  const BusInfoDetails({Key? key, required this.busInfoDetails})
      : super(key: key);
  final String busInfoDetails;

  @override
  Widget build(BuildContext context) {
    return Text(busInfoDetails, style: subTitleStyle().copyWith());
  }
}
