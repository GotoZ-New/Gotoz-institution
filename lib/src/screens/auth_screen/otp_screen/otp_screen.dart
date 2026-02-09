import 'package:flutter/material.dart';
import 'package:locus_school/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../../constants/colors.dart';
import '../../../constants/text_style.dart';
import '../../../helper/utils/size_config.dart';
import '../../../provider/auth/login_provider.dart';
import '../../../widgets/custom_widgets/button/custom_button.dart';
import '../../../widgets/custom_widgets/container/error_status_container.dart';
import '../../../widgets/custom_widgets/text_field/otp_text_field.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final loginProvider = Provider.of<LoginProvider>(context);
    // InternetConnectivityProvider internetConnectivityProvider =
    //     Provider.of<InternetConnectivityProvider>(context, listen: true);
    return SafeArea(
      child:
          // Provider.of<InternetConnectionStatus>(context) ==
          //         InternetConnectionStatus.disconnected
          //     ? NoInternetScreen()
          //     :
          Scaffold(
            body:
                // !internetConnectivityProvider.isNetworkAvailable
                //     ? const NoInternetScreen()
                //     :
                // Provider.of<InternetConnectionStatus>(context) ==
                //         InternetConnectionStatus.disconnected
                //     ? const NoInternetScreen()
                //     :
                SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                            left: getProportionateScreenWidth(0),
                          ),
                          child: InkWell(
                            onTap: () => Navigator.of(context).pop(),
                            child: Icon(
                              Icons.arrow_back,
                              size: getProportionateScreenWidth(28),
                            ),
                          ),
                        ),
                        SizedBox(height: getProportionateScreenHeight(40)),
                        Text(
                          AppLocalizations.of(context)!.enter_otp.toString(),
                          style: headingTextStyle().copyWith(
                            fontSize: getProportionateScreenWidth(24),
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: getProportionateScreenHeight(16)),
                        Row(
                          children: [
                            Text(
                              "${AppLocalizations.of(context)!.otp_title} ",
                              style: subTitleStyle().copyWith(
                                fontSize: getProportionateScreenWidth(16),
                              ),
                            ),
                            Consumer<LoginProvider>(
                              builder: (context, value, child) {
                                return Text(
                                  value.mobileNumber.toString().replaceRange(
                                    2,
                                    8,
                                    "xxxxxx",
                                  ),
                                  style: subTitleStyle().copyWith(
                                    fontSize: getProportionateScreenWidth(12),
                                    color: Colors.black,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                        SizedBox(height: getProportionateScreenHeight(28)),
                        OTPField(loginProvider: loginProvider),
                        Consumer<LoginProvider>(
                          builder: (context, provider, _) {
                            return provider.isOTPError
                                ? Padding(
                                    padding: const EdgeInsets.only(
                                      top: 8.0,
                                      left: 8.0,
                                    ),
                                    child: Text(
                                      "Invalid OTP",
                                      style: subTitleStyle().copyWith(
                                        color: Colors.red,
                                      ),
                                    ),
                                  )
                                : const SizedBox.shrink();
                          },
                        ),
                        SizedBox(height: getProportionateScreenHeight(28)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              AppLocalizations.of(
                                    context,
                                  )!.did_not_receive_otp.toString() +
                                  " ",
                              style: subTitleStyle().copyWith(
                                fontSize: getProportionateScreenWidth(16),
                              ),
                            ),
                            GestureDetector(
                              onTap: loginProvider.isResendButtonEnable
                                  ? () {
                                      loginProvider.resendOTP();
                                    }
                                  : () {},
                              child: IntrinsicWidth(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Text(
                                      AppLocalizations.of(
                                        context,
                                      )!.resend.toString(),
                                      style: subTitleStyle().copyWith(
                                        fontSize: getProportionateScreenWidth(
                                          16,
                                        ),
                                        color:
                                            loginProvider.isResendButtonEnable
                                            ? CustomColor.blueColor
                                            : CustomColor.disabledColor,
                                      ),
                                    ),
                                    Container(
                                      height: 1,
                                      color: loginProvider.isResendButtonEnable
                                          ? CustomColor.blueColor
                                          : CustomColor.disabledColor,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        loginProvider.isLoginError
                            ? ErrorStatusContainer(
                                errorMessage: loginProvider.errorMessage,
                              )
                            : SizedBox(
                                height: getProportionateScreenHeight(54),
                              ),
                        Center(
                          child: CustomButton(
                            verticalPadding: 16,
                            width: SizeConfig.screenWidth,
                            textSize: 16,
                            label: AppLocalizations.of(
                              context,
                            )!.login.toString(),
                            isEnabled: loginProvider.loginButtonEnabled,
                            onTap: () => loginProvider.loginButtonEnabled
                                ? loginProvider.login(context)
                                : () {},
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
          ),
    );
  }
}
