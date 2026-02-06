import 'package:flutter/material.dart';

import 'colors.dart';

final otpTextFieldBorder = OutlineInputBorder(
  borderRadius: BorderRadius.circular(8.0),
  borderSide: BorderSide(color: CustomColor.textFieldBorderColor),
);
final otpTextFieldErrorBorder = OutlineInputBorder(
  borderRadius: BorderRadius.circular(8.0),
  borderSide: BorderSide(color: CustomColor.errorStatusColor),
);
final otpInputDecoration = InputDecoration(
  contentPadding: const EdgeInsets.symmetric(vertical: 16.0),
  border: otpTextFieldBorder,
  focusedBorder: otpTextFieldBorder.copyWith(
    borderSide: BorderSide(color: CustomColor.textFieldFocusedBorderColor),
  ),
  enabledBorder: otpTextFieldBorder,
);
final otpErrorDecoration = InputDecoration(
  contentPadding: const EdgeInsets.symmetric(vertical: 16.0),
  border: otpTextFieldErrorBorder,
  focusedBorder: otpTextFieldBorder.copyWith(
    borderSide: BorderSide(color: CustomColor.errorStatusColor),
  ),
  enabledBorder: otpTextFieldErrorBorder,
);
final boxShadow = BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(20),
  boxShadow: const [
    BoxShadow(
      color: Color.fromRGBO(5, 31, 50, 0.06),
      blurRadius: 20,
      offset: Offset(0, 4),
    ),
  ],
);
