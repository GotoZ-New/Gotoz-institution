import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../constants/api_url.dart';
import '../../../constants/app_text.dart';
import '../../../constants/local_storage_constant.dart';
import '../../network/base_api_services.dart';
import '../../network/network_api_service.dart';

class AttendanceRepo {
  FlutterSecureStorage storage = const FlutterSecureStorage();
  BaseApiServices apiServices = NetworkApiService();

  Future<dynamic> manualAttendance(Map params) async {
    try {
      params["institution_id"] = await storage.read(key: "institution_id");

      params["manual_scan"] = true;
      var endPoint = await getStudentAttendanceEndPoint();
      dynamic response =
          await apiServices.getPostAuthApiResponse(endPoint, params);
      return response;
    } catch (e) {}
  }

  Future<dynamic> manualBusAttendance(Map params) async {
    try {
      params["institution_id"] = await storage.read(key: "institution_id");

      params["manual_scan"] = true;

      dynamic response = await apiServices.getPostAuthApiResponse(
          APIUrl.gateKeeperBusScanEndPoint, params);
      return response;
    } catch (e) {}
  }

  Future<dynamic> scanAttendance(
    Map params,
    isStudent,
  ) async {
    try {
      params["institution_id"] = await storage.read(key: "institution_id");

      params["manual_scan"] = false;

      var endPoint = isStudent
          ? await getStudentAttendanceEndPoint()
          : APIUrl.gateKeeperBusScanEndPoint;
      dynamic response =
          await apiServices.getPostAuthApiResponse(endPoint, params);
      return response;
    } catch (e) {}
  }

  getStudentAttendanceEndPoint() async {
    var category = await storage.read(key: LocalStorageConstant.category);

    switch (category) {
      case AppText.teacher:
        return APIUrl.loginTeacherEndPoint;
      case AppText.nanny:
        return APIUrl.getScanDetailEndPoint;
      case AppText.gateKeeper:
        return APIUrl.gateKeeperStudentScanEndPoint;
    }
  }
}
