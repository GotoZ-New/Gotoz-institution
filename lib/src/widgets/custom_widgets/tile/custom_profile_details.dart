import 'package:flutter/material.dart';

import '../../../constants/text_style.dart';
import '../box/horizontal_box.dart';
import '../shimmer/shimmer.dart';

class ProfileDetails extends StatelessWidget {
  const ProfileDetails(
      {Key? key, required this.profileLabel, required this.profileValue})
      : super(key: key);
  final String profileLabel;
  final String profileValue;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 24, left: 24),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Text(
              profileLabel,
              style: headingTextStyle()
                  .copyWith(fontSize: 14, fontWeight: FontWeight.w400),
            ),
          ),
          profileValue == ": "
              ? Expanded(
                  flex: 2,
                  child: Shimmer.fromColors(
                      child: Container(
                        height: 15,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          boxShadow: const [
                            BoxShadow(
                              color: Color.fromRGBO(5, 31, 50, 0.08),
                              blurRadius: 15.0,
                            ),
                          ],
                        ),
                      ),
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!),
                )
              : Expanded(
                  flex: 2,
                  child: Text(
                    profileValue,
                    style: headingTextStyle()
                        .copyWith(fontSize: 14, fontWeight: FontWeight.w400),
                  ),
                ),
        ],
      ),
    );
  }
}

class ProfileDetailsSkelton extends StatelessWidget {
  const ProfileDetailsSkelton({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 24, left: 24),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Shimmer.fromColors(
                child: Container(
                  height: 15,
                  decoration: BoxDecoration(
                    color: Colors.grey[400]!,
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: const [
                      BoxShadow(
                        color: Color.fromRGBO(5, 31, 50, 0.08),
                        blurRadius: 15.0,
                      ),
                    ],
                  ),
                ),
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!),
          ),
          const HorizontalBox(width: 24),
          Expanded(
            flex: 3,
            child: Shimmer.fromColors(
                child: Container(
                  height: 15,
                  decoration: BoxDecoration(
                    color: Colors.grey[400]!,
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: const [
                      BoxShadow(
                        color: Color.fromRGBO(5, 31, 50, 0.08),
                        blurRadius: 15.0,
                      ),
                    ],
                  ),
                ),
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!),
          )
        ],
      ),
    );
  }
}
