import 'package:flutter/material.dart';

import '../../../constants/colors.dart';
import '../../../helper/utils/image_url_generate.dart';

class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    Key? key,
    required this.imageUrl,
  }) : super(key: key);
  final String imageUrl;
  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration:
          BoxDecoration(color: CustomColor.yellowColor, shape: BoxShape.circle),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Image.asset(
          generateIconsUrl(imageUrl),
          height: 16,
        ),
      ),
    );
  }
}
