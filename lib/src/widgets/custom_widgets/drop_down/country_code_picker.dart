import 'package:flutter/material.dart';
import '../../../constants/colors.dart';
import '../../../constants/text_style.dart';
import '../../../provider/auth/login_provider.dart';

class CountryCodePicker extends StatelessWidget {
  const CountryCodePicker({
    Key? key,
    required this.loginProvider,
  }) : super(key: key);

  final LoginProvider loginProvider;

  @override
  Widget build(BuildContext context) {
    return DropdownButton(
      value: loginProvider.initialCountryCode,
      underline: const SizedBox(),
      icon: Icon(Icons.keyboard_arrow_down,
          color: CustomColor.textFieldIconColor),
      items: loginProvider.countryCodes.map((String items) {
        return DropdownMenuItem(
          value: items,
          child: Text(
            items,
            style: headingTextStyle().copyWith(fontSize: 18),
          ),
        );
      }).toList(),
      onChanged: ((value) => loginProvider.changeDropDown(value)),
    );
  }
}
