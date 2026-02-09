import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';

import '../../api/repo/api_route.dart';
import '../../api/repo/auth/auth_repo.dart';
import '../../constants/app_text.dart';
import '../../constants/colors.dart';
import '../../constants/local_storage_constant.dart';
import '../../helper/utils/device_info.dart';
import '../../helper/utils/loader_dialog.dart';
import '../../helper/utils/navigation.dart';
import '../../helper/utils/toast_message.dart';
import '../../screens/auth_screen/otp_screen/otp_screen.dart';
import '../../screens/gate_keeper_screen/gate_keeper_main_screen.dart';
import '../../screens/nanny_screen/main_screen/nanny_main_screen.dart';
import '../../screens/teacher_module_screen/teacher_main_screen.dart';
import '../common/bottom_provider.dart';

class LoginProvider extends ChangeNotifier {
  final storage = const FlutterSecureStorage();

  APIRoute apiRoute = APIRoute();
  String initialCountryCode = "+ 91";
  String employeeId = "";
  String institutionId = "";
  String mobileNumber = "";
  String mobileNumberWithCountryCode = "";
  String currentSelectedInstitutions = "";
  String errorMessage = "";
  String otpValue = "";
  String category = "";
  String? pendingOtp;

  TextEditingController otpController1 = TextEditingController();
  TextEditingController otpController2 = TextEditingController();
  TextEditingController otpController3 = TextEditingController();
  TextEditingController otpController4 = TextEditingController();
  TextEditingController otpController5 = TextEditingController();
  TextEditingController otpController6 = TextEditingController();
  late TextEditingController mobileNumberController;

  List<String> institutionList = [];

  bool isError = false;
  bool isLoginError = false;
  bool isLogged = false;

  bool isOTPError = false;
  bool loadedInstitution = false;
  bool getOTPButtonEnabled = false;
  bool loginButtonEnabled = false;
  bool isResendButtonEnable = true;

  int mobileNumberValidationDigits = 10;

  var countryCodes = ['+ 91', '+ 971'];

  employeeIdChanged(value) {
    employeeId = value;
    isError = false;
    validate();
  }

  initialize() {
    mobileNumberController = TextEditingController();
    employeeId = "";
    mobileNumber = "";
    getOTPButtonEnabled = false;
  }

  @override
  dispose() {
    mobileNumberController.dispose();
    employeeId = "";
  }

  phoneNumberChanged(countryCode, value) {
    mobileNumber = value;
    mobileNumberWithCountryCode =
        initialCountryCode.replaceAll(" ", "") + " " + mobileNumber;
    isError = false;

    validate();
  }

  validate() {
    if (mobileNumber.length == mobileNumberValidationDigits &&
        employeeId.isNotEmpty) {
      getOTPButtonEnabled = true;
    } else {
      getOTPButtonEnabled = false;
    }
    notifyListeners();
  }

  changeDropDown(value) {
    initialCountryCode = value;
    if (value == "+ 91") {
      mobileNumberValidationDigits = 10;
      mobileNumberController.clear();
    } else {
      mobileNumberValidationDigits = 9;
      mobileNumberController.clear();
    }
    phoneNumberChanged(initialCountryCode, mobileNumber);
    validate();
    notifyListeners();
  }

  goToOTPScreen(context, id) async {
    isError = false;
    notifyListeners();
    institutionId = id;
    loaderDialog(context);
    Map params = {
      "institution_id": institutionId,
      "employee_id": employeeId,
      "phone_number": mobileNumberWithCountryCode,
    };

    try {
      var response = await AuthRepository().getOTPApi(params);
      Navigator.pop(context);
      if (response.statusCode == 200) {
        var signUpData = jsonDecode(response.body.toString());

        print(signUpData);
        var records = signUpData["records"];
        if (records is List && records.isNotEmpty) {
          pendingOtp = records[0]["otp"]?.toString();
        } else if (records is Map) {
          pendingOtp = records["otp"]?.toString();
        }
        clearTextField();
        navigationToScreen(context, const OtpScreen());
      } else {
        isError = true;
        if (response.statusCode == 404) {
          errorMessage = "Login credentials is incorrect";
        } else if (response.statusCode == 401) {
          errorMessage = "This credentials is already logged in other device";
        } else if (response.statusCode == 123) {
          errorMessage = response.body.toString();
        } else if (response.statusCode == 111) {
          errorMessage = response.body.toString();
        }
      }
    } catch (e) {
      Navigator.pop(context);
      isError = true;
      errorMessage = "Something went wrong. Please try again.";
      print("goToOTPScreen error: $e");
    }
    notifyListeners();
  }

  otpValid(isOTP) {
    loginButtonEnabled = isOTP;
    notifyListeners();
  }

  login(BuildContext context) async {
    print("1");
    isOTPError = false;
    notifyListeners();
    loaderDialog(context);
    final deviceId = await DeviceInfo().getDeviceId();
    final deviceToken = await DeviceInfo().getDeviceToken();
    Map params = {
      "institution_id": institutionId,
      "employee_id": employeeId,
      "phone_number": mobileNumberWithCountryCode,
      "otp": otpValue,
      "device_id": deviceId,
      "device_token": deviceToken,
    };

    print(params);
    var response = await AuthRepository().loginApi(params);
    print(response.statusCode);
    print(response.body);
    Navigator.pop(context);
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body.toString());

      await storage.write(
        key: "nanny_name",
        value: data["records"][0]["nanny_name"],
      );
      await storage.write(
        key: "access_token",
        value: data["records"][0]["access_token"],
      );
      var isAllocatedStatus = await storage.write(
        key: "is_allocated",
        value: data["records"][0]["is_allocated"].toString(),
      );

      await storage.write(key: "employee_id", value: employeeId);
      await storage.write(
        key: "phone_number",
        value: mobileNumberWithCountryCode,
      );

      await storage.write(key: "isLogged", value: "true");
      isOTPError = false;
      var category = await storage.read(key: LocalStorageConstant.category);
      context.read<BottomProvider>().changeDetailsNavigation(0, context);
      switch (category) {
        case AppText.teacher:
          removeAllScreenFromStack(context, const TeacherMainScreen());
          break;
        case AppText.nanny:
          removeAllScreenFromStack(
            context,
            NannyMainScreen(
              isAllocatedStatus:
                  data["records"][0]["is_allocated"].toString() == "true"
                  ? true
                  : false,
            ),
          );
          break;
        case AppText.gateKeeper:
          removeAllScreenFromStack(context, const GateKeeperMainScreen());
          break;
      }
    } else {
      isOTPError = true;
      notifyListeners();
    }
  }

  clearTextField() {
    otpController1.text = "";
    otpController2.text = "";
    otpController3.text = "";
    otpController4.text = "";
    otpController5.text = "";
    otpController6.text = "";
  }

  resendOTP() async {
    isOTPError = false;
    notifyListeners();
    Map params = {
      "institution_id": institutionId,
      "employee_id": employeeId,
      "phone_number": mobileNumberWithCountryCode,
    };

    var response = await AuthRepository().getOTPApi(params);
    print(response.body);
    if (response.statusCode == 200) {
      clearTextField();
      isResendButtonEnable = false;

      notifyListeners();
      toastMessage(
        "OTP has been sent to ${mobileNumber.replaceRange(2, 8, "xxxxxx")}",
        CustomColor.toastBackgroundColor,
        Colors.white,
      );
      Future.delayed(const Duration(seconds: 30), () {
        isResendButtonEnable = true;
        notifyListeners();
      });
    }
  }

  void autoFillOTP() {
    if (pendingOtp != null && pendingOtp!.length == 6) {
      otpController1.text = pendingOtp![0];
      otpController2.text = pendingOtp![1];
      otpController3.text = pendingOtp![2];
      otpController4.text = pendingOtp![3];
      otpController5.text = pendingOtp![4];
      otpController6.text = pendingOtp![5];
      otpValue = pendingOtp!;
      loginButtonEnabled = true;
      pendingOtp = null;
      notifyListeners();
    }
  }

  void isOTPChanged() {
    isOTPError = false;
    notifyListeners();
  }

  void changeErrorStatus(bool bool) async {
    await getCategory();
    isError = false;
    notifyListeners();
  }

  getCategory() async {
    category = (await storage.read(key: LocalStorageConstant.category))!;
    print(category);
    notifyListeners();
  }
}
