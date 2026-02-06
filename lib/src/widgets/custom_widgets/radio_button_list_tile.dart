import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../constants/text_style.dart';
import '../../helper/utils/size_config.dart';

class RadioListTiles extends StatelessWidget {
  const RadioListTiles({
    Key? key,
    required this.isSelected,
    required this.languageLabel,
    this.isComingSoon = false,
  }) : super(key: key);
  final bool isSelected;
  final String languageLabel;
  final bool isComingSoon;

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Row(
      children: [
        isSelected
            ? const SelectRadioButton(
                bgSize: 18,
                fgSize: 14,
              )
            : const UnselectedRadioButton(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            languageLabel,
            style: subTitleStyle().copyWith(
                fontSize: getProportionateScreenWidth(18),
                color: isSelected
                    ? CustomColor.buttonBackground
                    : CustomColor.disabledColor),
          ),
        ),
        const Spacer(),
        if (isComingSoon)
          Text(
            "coming soon ...",
            style: subTitleStyle(),
          )
      ],
    );
  }

  getProportionateScreenHeight(int i) {}
}

class UnselectedRadioButton extends StatelessWidget {
  const UnselectedRadioButton({
    Key? key,
    this.size = 16,
  }) : super(key: key);
  final double size;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border:
            Border.all(width: 1, color: CustomColor.subTitle.withOpacity(0.3)),
      ),
    );
  }
}

class SelectRadioButton extends StatelessWidget {
  const SelectRadioButton({
    Key? key,
    this.bgSize = 16,
    this.fgSize = 12,
  }) : super(key: key);
  final double bgSize;
  final double fgSize;
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          height: bgSize,
          width: bgSize,
          decoration: BoxDecoration(
              shape: BoxShape.circle, color: CustomColor.buttonBackground),
        ),
        Container(
          height: fgSize,
          width: fgSize,
          decoration: BoxDecoration(
              shape: BoxShape.circle, color: CustomColor.yellowColor),
        ),
      ],
    );
  }
}
