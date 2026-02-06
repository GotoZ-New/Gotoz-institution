import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../constants/colors.dart';
import '../../../constants/text_style.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField(
      {Key? key,
      required this.onChange,
      required this.keyboardType,
      required this.isError,
      this.textCaptialization = TextCapitalization.none,
      this.hintText = ""})
      : super(key: key);
  final ValueSetter<String>? onChange;
  final TextInputType keyboardType;
  final bool isError;
  final TextCapitalization textCaptialization;
  final String hintText;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 50,
          child: TextField(
            inputFormatters: textCaptialization == TextCapitalization.characters
                ? [
                    FilteringTextInputFormatter(RegExp("[A-Z 0-9]"),
                        allow: true),
                  ]
                : [],
            textCapitalization: textCaptialization,
            decoration: InputDecoration(
                hintText: hintText,
                hintStyle: const TextStyle(fontSize: 14, color: Colors.grey),
                isDense: true,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide:
                        BorderSide(color: CustomColor.textFieldBorderColor)),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.black))),
            cursorWidth: 1.2,
            cursorColor: Colors.black,
            keyboardType: keyboardType,
            onChanged: onChange,
            style: headingTextStyle().copyWith(fontSize: 18),
          ),
        ),
        isError
            ? Padding(
                padding: const EdgeInsets.only(top: 8.0, right: 4.0),
                child: Text(
                  "Field is required",
                  style: subTitleStyle().copyWith(color: Colors.red),
                ),
              )
            : const SizedBox.shrink()
      ],
    );
  }
}

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    return TextEditingValue(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}
