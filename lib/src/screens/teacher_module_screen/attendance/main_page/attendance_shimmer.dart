import 'package:flutter/material.dart';
import '../../../../widgets/custom_widgets/shimmer/shimmer.dart';

import '../../../../helper/utils/size_config.dart';

Shimmer attendanceShimmerView(BuildContext context) {
  SizeConfig().init(context);

  return Shimmer.fromColors(
      child: ListView.builder(
        itemCount: 10,
        physics: const BouncingScrollPhysics(),
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: EdgeInsets.only(
                right: 16,
                left: 16,
                bottom: getProportionateScreenHeight(16),
                top: getProportionateScreenHeight(20)),
            child: Container(
              height: getProportionateScreenHeight(126),
              width: double.maxFinite,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.white,
                boxShadow: const [
                  BoxShadow(
                    color: Color.fromRGBO(5, 31, 50, 0.08),
                    blurRadius: 15.0,
                  ),
                ],
              ),
            ),
          );
        },
      ),
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!);
}
