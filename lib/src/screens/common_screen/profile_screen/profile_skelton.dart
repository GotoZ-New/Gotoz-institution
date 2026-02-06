import 'package:flutter/material.dart';

import '../../../helper/utils/size_config.dart';
import '../../../widgets/custom_widgets/box/vertical_box.dart';
import '../../../widgets/custom_widgets/shimmer/shimmer.dart';
import '../../../widgets/custom_widgets/tile/custom_profile_details.dart';

class ProfileSkelton extends StatelessWidget {
  const ProfileSkelton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(shrinkWrap: true, children: [
      Container(
          color: Colors.white,
          child: Column(
            children: [
              Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  width: getProportionateScreenWidth(120),
                  height: getProportionateScreenHeight(120),
                  decoration: ShapeDecoration(
                    color: Colors.grey[400]!,
                    shape: const CircleBorder(),
                  ),
                ),
              ),
              const VerticalBox(height: 56),
              const ProfileDetailsSkelton(),
              const VerticalBox(height: 24),
              const ProfileDetailsSkelton(),
              const VerticalBox(height: 24),
              const ProfileDetailsSkelton(),
              const VerticalBox(height: 16),
            ],
          ))
    ]);
  }
}
