import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:provider/provider.dart';

import '../../../constants/text_style.dart';
import '../../../helper/extension/buildcontext/localization.dart';
import '../../../helper/utils/size_config.dart';
import '../../../provider/auth/login_provider.dart';
import '../../../widgets/custom_widgets/box/vertical_box.dart';
import '../../../widgets/custom_widgets/button/custom_button.dart';
import '../../../widgets/custom_widgets/container/error_status_container.dart';
import '../../../widgets/custom_widgets/text_field/custom_text_field.dart';
import '../../../widgets/custom_widgets/text_field/mobile_number_text_field.dart';
import '../../common_screen/no_internet_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key, this.institutionId}) : super(key: key);
  final String? institutionId;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final storage = const FlutterSecureStorage();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      Provider.of<LoginProvider>(context, listen: false)
          .changeErrorStatus(false);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ));
    // InternetConnectivityProvider internetConnectivityProvider =
    //     Provider.of<InternetConnectivityProvider>(context, listen: true);
    SizeConfig().init(context);
    return SafeArea(
        child: Provider.of<InternetConnectionStatus>(context) ==
                InternetConnectionStatus.disconnected
            ? const NoInternetScreen()
            : Scaffold(
                body:
                    //  !internetConnectivityProvider.isNetworkAvailable
                    //     ? const NoInternetScreen()
                    //     :
                    Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SingleChildScrollView(
                    reverse: true,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const VerticalBox(height: 84),
                        Consumer<LoginProvider>(builder: (context, pro, _) {
                          return WelcomeText(
                            category: pro.category,
                          );
                        }),
                        const VerticalBox(height: 40),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.localeString.employee_id.toString(),
                              style: subTitleStyle(),
                            ),
                            SizedBox(
                              height: getProportionateScreenHeight(12),
                            ),
                            SizedBox(
                              child: Consumer<LoginProvider>(
                                builder: (context, provider, _) {
                                  return CustomTextField(
                                    hintText:
                                        "Only capital letters and numbers are allowed",
                                    textCaptialization:
                                        TextCapitalization.characters,
                                    onChange: (value) {
                                      provider.employeeIdChanged(value);
                                    },
                                    keyboardType: TextInputType.name,
                                    isError: false,
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                        const VerticalBox(height: 12),
                        Text(
                          context.localeString.mobile_number.toString(),
                          style: subTitleStyle(),
                        ),
                        SizedBox(
                          height: getProportionateScreenHeight(12),
                        ),
                        SizedBox(
                          height: 50,
                          child: Consumer<LoginProvider>(
                              builder: (context, provider, _) {
                            return MobileNumberTextField(
                              loginProvider: provider,
                            );
                          }),
                        ),
                        const ErrorMessageWidget(),
                        Consumer<LoginProvider>(
                          builder: (context, provider, _) {
                            return CustomButton(
                              verticalPadding: 16,
                              textSize: 16,
                              width: SizeConfig.screenWidth,
                              label: context.localeString.get_otp.toString(),
                              onTap: () => provider.goToOTPScreen(
                                  context, widget.institutionId),
                              isEnabled: provider.getOTPButtonEnabled,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ));
  }
}

class ErrorMessageWidget extends StatelessWidget {
  const ErrorMessageWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<LoginProvider>(builder: (context, provider, _) {
      return SizedBox(
        child: provider.isError
            ? ErrorStatusContainer(errorMessage: provider.errorMessage)
            : SizedBox(
                height: getProportionateScreenHeight(59),
              ),
      );
    });
  }
}

class WelcomeText extends StatelessWidget {
  const WelcomeText({
    Key? key,
    required this.category,
  }) : super(key: key);
  final String category;
  @override
  Widget build(BuildContext context) {
    return Text(context.localeString.welcome_to_locus + "  ($category)",
        style: headingTextStyle().copyWith(
          fontSize: getProportionateScreenWidth(34),
        ));
  }
}
