import 'package:flutter/material.dart';

import '../../../constants/colors.dart';

class UnselectedRadioButton extends StatelessWidget {
  const UnselectedRadioButton({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 24,
      width: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(width: 1.5, color: CustomColor.buttonBackground),
      ),
    );
  }
}

class SelectRadioButton extends StatelessWidget {
  const SelectRadioButton({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          height: 24,
          width: 24,
          decoration: BoxDecoration(
              shape: BoxShape.circle, color: CustomColor.buttonBackground),
        ),
        Container(
          height: 15,
          width: 15,
          decoration:
              const BoxDecoration(shape: BoxShape.circle, color: Colors.yellow),
        ),
      ],
    );
  }
}
