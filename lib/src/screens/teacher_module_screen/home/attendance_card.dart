import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../constants/colors.dart';
import '../../../widgets/custom_widgets/box/horizontal_box.dart';
import '../../../widgets/custom_widgets/box/vertical_box.dart';
import '../../../widgets/custom_widgets/circular_progress_bar/circular_percentage_indicator.dart';

class RealTimeAttendanceCard extends StatelessWidget {
  const RealTimeAttendanceCard({
    Key? key,
    required this.circularRadius,
    required this.circularLineWidth,
    required this.present,
    required this.absent,
  }) : super(key: key);
  final double circularRadius;
  final double circularLineWidth;
  final int present;
  final int absent;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color.fromRGBO(5, 31, 50, 0.08),
              blurRadius: 15.0,
              spreadRadius: 5.0,
              offset: Offset(
                5.0,
                5.0,
              ),
            )
          ],
          color: Colors.white),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(0, 24, 24, 24),
        child: Row(
          children: [
            const HorizontalBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  """Today’s\nAttendance""",
                  style: GoogleFonts.outfit(
                      textStyle: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: CustomColor.buttonBackground)),
                ),
                const VerticalBox(height: 12),
                Text(
                  "${present.toString()}/${(absent).toString()}",
                  style: GoogleFonts.outfit(
                      textStyle: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(5, 31, 50, 0.6))),
                ),
              ],
            ),
            const Spacer(),
            Center(
                child: CircularPercentIndicator(
              animation: true,
              radius: 50,
              lineWidth: 15,
              percent: (present == 0 && absent == 0)
                  ? 0
                  : ((present / (absent)) * 100 / 100) > 1.0
                      ? 1
                      : ((present / (absent)) * 100 / 100),
              center: Text((((present / (absent)) * 100).isNaN
                      ? 0
                      : ((present / (absent)) * 100).round().toString() + "%")
                  .toString()),
              circularStrokeCap: CircularStrokeCap.round,
              progressColor: ((present / (absent) * 100) > 50
                  ? const Color.fromRGBO(94, 173, 57, 1)
                  : const Color.fromRGBO(216, 62, 62, 1)),
            ))
          ],
        ),
      ),
    );
  }
}
