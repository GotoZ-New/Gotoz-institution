import 'package:flutter/material.dart';

import '../../../constants/colors.dart';
import '../text/title_text.dart';

class CircleButton extends StatelessWidget {
  const CircleButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const TitleTextWidget(
            title: "Tap to scan QR code",
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                    color: const Color.fromRGBO(
                      0,
                      0,
                      0,
                      0.08,
                    ),
                    width: 2)),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: const Color.fromRGBO(
                        0,
                        0,
                        0,
                        0.08,
                      ),
                      width: 2)),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: const Color.fromRGBO(
                          0,
                          0,
                          0,
                          0.08,
                        ),
                        width: 2)),
                child: Container(
                  height: 120,
                  width: 120,
                  decoration: BoxDecoration(
                      color: CustomColor.yellowColor, shape: BoxShape.circle),
                  child: const Center(
                    child: Text(
                      "ID\nScan",
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
