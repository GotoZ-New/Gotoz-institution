import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../constants/decoration.dart';
import '../../../constants/text_style.dart';
import '../../../helper/utils/size_config.dart';
import '../../../provider/auth/login_provider.dart';

class OTPField extends StatefulWidget {
  const OTPField({Key? key, required this.loginProvider}) : super(key: key);
  final LoginProvider loginProvider;

  @override
  State<OTPField> createState() => _OTPFieldState();
}

class _OTPFieldState extends State<OTPField> {
  FocusNode? pin1FN;
  FocusNode? pin2FN;
  FocusNode? pin3FN;
  FocusNode? pin4FN;
  FocusNode? pin5FN;
  FocusNode? pin6FN;
  FocusNode keyFocus = FocusNode();
  List focusNodes = [];
  List controller = [];
  @override
  void initState() {
    super.initState();
    pin1FN = FocusNode();
    pin2FN = FocusNode();
    pin3FN = FocusNode();
    pin4FN = FocusNode();
    pin5FN = FocusNode();
    pin6FN = FocusNode();

    focusNodes = [pin1FN, pin2FN, pin3FN, pin4FN, pin5FN, pin6FN];
    controller = [
      widget.loginProvider.otpController1,
      widget.loginProvider.otpController2,
      widget.loginProvider.otpController3,
      widget.loginProvider.otpController4,
      widget.loginProvider.otpController5,
      widget.loginProvider.otpController6,
    ];

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.loginProvider.pendingOtp != null) {
        widget.loginProvider.autoFillOTP();
        context.read<LoginProvider>().login(context);
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: List.generate(
        controller.length,
        (index) => Form(
          child: SizedBox(
            width: size.width / 7.4,
            child: Consumer<LoginProvider>(
              builder: (context, pro, _) {
                return OTPFormField(
                  focusNode: focusNodes[index],
                  controller: controller[index],
                  onChange: (String value) {
                    pro.isOTPChanged();

                    checkFocus(
                      value,
                      index == controller.length - 1 ? true : false,
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  void checkFocus(String value, bool isLast) {
    if (value.length == 1) {
      if (isLast) {
        FocusScope.of(context).unfocus();
      } else {
        FocusScope.of(context).nextFocus();
      }
    } else if (value.isEmpty) {
      FocusScope.of(context).previousFocus();
    }
    if (widget.loginProvider.otpController1.text.isNotEmpty &&
        widget.loginProvider.otpController2.text.isNotEmpty &&
        widget.loginProvider.otpController3.text.isNotEmpty &&
        widget.loginProvider.otpController4.text.isNotEmpty &&
        widget.loginProvider.otpController5.text.isNotEmpty &&
        widget.loginProvider.otpController6.text.isNotEmpty) {
      widget.loginProvider.otpValid(true);
      widget.loginProvider.otpValue =
          widget.loginProvider.otpController1.text +
          widget.loginProvider.otpController2.text +
          widget.loginProvider.otpController3.text +
          widget.loginProvider.otpController4.text +
          widget.loginProvider.otpController5.text +
          widget.loginProvider.otpController6.text;
      context.read<LoginProvider>().login(context);
    } else {
      widget.loginProvider.otpValid(false);
    }
  }
}

class OTPFormField extends StatelessWidget {
  const OTPFormField({
    Key? key,
    required this.focusNode,
    required this.controller,
    required this.onChange,
    this.isError = false,
  }) : super(key: key);
  final ValueSetter<String>? onChange;
  final FocusNode focusNode;
  final TextEditingController controller;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      autofocus: true,
      style: pinStyle,
      keyboardType: const TextInputType.numberWithOptions(
        signed: false,
        decimal: false,
      ),
      focusNode: focusNode,
      textAlign: TextAlign.center,
      decoration: isError ? otpErrorDecoration : otpInputDecoration,
      cursorColor: Colors.black,
      cursorHeight: getProportionateScreenHeight(40),
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(1),
      ],
      onChanged: onChange,
    );
  }
}
