import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../helper/utils/size_config.dart';
import '../../../../widgets/custom_widgets/box/horizontal_box.dart';

class CustomInOutDetails extends StatelessWidget {
  const CustomInOutDetails(
      {Key? key, required this.inTime, required this.outTime})
      : super(key: key);

  final String inTime;
  final String outTime;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        inTime == ""
            ? const SizedBox.shrink()
            : CircleAvatar(
                backgroundColor: const Color.fromRGBO(94, 173, 57, 1),
                radius: getProportionateScreenHeight(5),
              ),
        const HorizontalBox(width: 8),
        Expanded(
            child: Text(
          inTime,
          style: GoogleFonts.outfit(
              textStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Color.fromRGBO(5, 31, 50, 0.6))),
        )),
        const HorizontalBox(width: 10),
        Expanded(
          child: Row(
            children: [
              outTime == ""
                  ? const SizedBox.shrink()
                  : CircleAvatar(
                      backgroundColor: const Color.fromRGBO(182, 73, 73, 1),
                      radius: getProportionateScreenHeight(5),
                    ),
              const HorizontalBox(width: 8),
              Text(
                outTime,
                style: GoogleFonts.outfit(
                    textStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Color.fromRGBO(5, 31, 50, 0.6))),
              ),
            ],
          ),
        )
      ],
    );
  }
}
