import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../constants/colors.dart';
import '../../../constants/text_style.dart';
import '../../../helper/utils/size_config.dart';
import '../../../provider/auth/login_provider.dart';
import '../drop_down/country_code_picker.dart';

class MobileNumberTextField extends StatefulWidget {
  const MobileNumberTextField({Key? key, required this.loginProvider})
      : super(key: key);
  final LoginProvider loginProvider;

  @override
  State<MobileNumberTextField> createState() => _MobileNumberTextFieldState();
}

class _MobileNumberTextFieldState extends State<MobileNumberTextField> {
  @override
  void initState() {
    widget.loginProvider.initialize();
    super.initState();
  }

  @override
  void dispose() {
    widget.loginProvider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LoginProvider>(builder: (context, pro, _) {
      return TextField(
        controller: pro.mobileNumberController,
        decoration: InputDecoration(
            prefixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                      top: getProportionateScreenHeight(2),
                      left: getProportionateScreenWidth(12)),
                  child: CountryCodePicker(loginProvider: widget.loginProvider),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 8.0, left: 2),
                  child: Container(
                      width: 2,
                      height: getProportionateScreenHeight(74),
                      color: CustomColor.textFieldBorderColor),
                )
              ],
            ),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide:
                    BorderSide(color: CustomColor.textFieldBorderColor)),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.black)),
            contentPadding: const EdgeInsets.fromLTRB(0, 12, 0, 0)),
        cursorWidth: 1.2,
        cursorColor: Colors.black,
        keyboardType: TextInputType.number,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(pro.mobileNumberValidationDigits),
        ],
        onChanged: (value) {
          widget.loginProvider.phoneNumberChanged(
              widget.loginProvider.initialCountryCode, value);
        },
        style: headingTextStyle().copyWith(fontSize: 18),
      );
    });
  }
}
