import '../config/api_config.dart';

class APIUrl {
  static String baseUrl = hostConfig["api_url"];
  static String imageBaseUrl = awsImageBaseUrl;
  static String versionUrl = "api/v1/";

  //END POINTS
  static var institutionEndPoint =
      "$baseUrl${versionUrl}nanny/nanny/institution-all";
  static var getNannyOTPEndPoint =
      "$baseUrl${versionUrl}nanny/nanny/login-otp";
  static var loginNannyEndPoint =
      "$baseUrl${versionUrl}nanny/nanny/login-credential";

  static var logoutEndPoint = "$baseUrl${versionUrl}nanny/nanny/logout";

  // https://api.gotoz.app/api/v1/nanny/nanny/logout/INS001

  //GATE KEEPER
  static var gateKeeperBusScanEndPoint =
      "$baseUrl${versionUrl}gate-keeper/scanning/bus-status";

  static var gateKeeperStudentScanEndPoint =
      "$baseUrl${versionUrl}gate-keeper/scanning/student-attendance";

  static var getTeacherOTPEndPoint =
      "$baseUrl${versionUrl}teacher/teacher/login-otp";
  static var loginTeacherEndPoint =
      "$baseUrl${versionUrl}teacher/teacher/login-credential";
  static var getGateKeeperOTPEndPoint =
      "$baseUrl${versionUrl}gate-keeper/gate_keeper/login-otp";
  static var loginGateKeeperEndPoint =
      "$baseUrl${versionUrl}gate-keeper/gate_keeper/login-credential";
  static var updateLocationEndPoint =
      "$baseUrl${versionUrl}nanny/tracking/live-location";
  static var getNannyDetailEndPoint =
      "$baseUrl${versionUrl}nanny/nanny/profile-details?institution_id=";

  static var getTeacherDetailEndPoint =
      "$baseUrl${versionUrl}teacher/teacher/profile-details?institution_id=";
  static var getGateKeeperDetailEndPoint =
      "$baseUrl${versionUrl}gate-keeper/gate_keeper/get-details/";

  static var getScanDetailEndPoint =
      "$baseUrl${versionUrl}nanny/tracking/student-attendance";
  static var getBusStatusChange =
      "$baseUrl${versionUrl}nanny/tracking/bus-status";
  static var postManualScanTeacher =
      "$baseUrl${versionUrl}teacher/scanning/student-attendance";

  static var getCompleteScanTeacher =
      "$baseUrl${versionUrl}teacher/scanning/class-today-attendance/";

  static var postCompleteScanTeacher =
      "$baseUrl${versionUrl}teacher/scanning/attendance-complete";

  static var getAttendanceHistoryTeacher =
      "$baseUrl${versionUrl}teacher/scanning/class-attendance-history/";

  static var getSpecificDateStudentHistory =
      "$baseUrl${versionUrl}teacher/scanning/class-attendance-history/date/";
  static var getSpecificStudentHistory =
      "$baseUrl${versionUrl}teacher/scanning/student-history/date/";
  static var changeNextLocation =
      "$baseUrl${versionUrl}nanny/tracking/stop-update";
  static var searchableField =
      "$baseUrl${versionUrl}teacher/teacher/class-details?institution_id=";
  static var busInOutUrl = "$baseUrl${versionUrl}nanny/tracking/scan-status/";
  static String aboutUrl = "https://www.gotoz.app/";

  //https://api.gotoz.app/api/v1/nanny/tracking/stop-update

}
