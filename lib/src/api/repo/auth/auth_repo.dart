import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../constants/api_url.dart';
import '../../../constants/app_text.dart';
import '../../../constants/local_storage_constant.dart';

import '../../network/base_api_services.dart';
import '../../network/network_api_service.dart';

class AuthRepository {
  FlutterSecureStorage storage = const FlutterSecureStorage();
  BaseApiServices apiServices = NetworkApiService();
  Future<dynamic> institutionGetApi() async {
    try {
      dynamic response = await apiServices.getGetApiResponse(
        APIUrl.institutionEndPoint,
      );

      return response;
    } catch (e) {
      print('API call error: $e');
      rethrow;
    }
  }

  Future<dynamic> loginApi(Map params) async {
    try {
      var endPoint = await getLoginEndPoint();
      dynamic response = await apiServices.getPostApiResponse(endPoint, params);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> getOTPApi(Map params) async {
    try {
      var endPoint = await getOTPEndPoint();
      dynamic response = await apiServices.getPostApiResponse(endPoint, params);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> getNannyDetailsApi() async {
    try {
      var institutionId = await storage.read(key: "institution_id");
      dynamic response = await apiServices.getGetAuthApiResponse(
        APIUrl.getNannyDetailEndPoint + institutionId.toString(),
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> getGateKeeperDetailsApi() async {
    try {
      var institutionId = await storage.read(key: "institution_id");
      dynamic response = await apiServices.getGetAuthApiResponse(
        APIUrl.getGateKeeperDetailEndPoint + institutionId.toString(),
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> getTeacherDetailsApi() async {
    try {
      var institutionId = await storage.read(key: "institution_id");
      dynamic response = await apiServices.getGetAuthApiResponse(
        APIUrl.getTeacherDetailEndPoint + institutionId.toString(),
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  getLoginEndPoint() async {
    var category = await storage.read(key: LocalStorageConstant.category);
    switch (category) {
      case AppText.teacher:
        return APIUrl.loginTeacherEndPoint;
      case AppText.nanny:
        return APIUrl.loginNannyEndPoint;
      case AppText.gateKeeper:
        return APIUrl.loginGateKeeperEndPoint;
    }
  }

  getOTPEndPoint() async {
    var category = await storage.read(key: LocalStorageConstant.category);
    switch (category) {
      case AppText.teacher:
        return APIUrl.getTeacherOTPEndPoint;
      case AppText.nanny:
        return APIUrl.getNannyOTPEndPoint;
      case AppText.gateKeeper:
        return APIUrl.getGateKeeperOTPEndPoint;
    }
  }

  Future<dynamic> getBusInOutDetails() async {
    var id = await storage.read(key: "institution_id");
    var busId = await storage.read(key: "bus_id");
    try {
      dynamic response = await apiServices.getGetAuthApiResponse(
        APIUrl.busInOutUrl + id.toString() + busId.toString(),
      );
      return response;
    } catch (e) {
      print("error");
    }
  }

  // logout() async {
  //   try {
  //     var id = await storage.read(key: LocalStorageConstant.institutionId);
  //     var header = {
  //       'Content-type': 'application/json',
  //       'Accept': 'application/json',
  //     };
  //     var token = await storage.read(key: "access_token");

  //     header["Authorization"] = "Bearer $token";
  //     var response = await http.post(
  //         Uri.parse(
  //           APIUrl.logoutEndPoint + id!,
  //         ),
  //         headers: header);
  //     return response;
  //   } catch (e) {
  //     return http.Response("Something went wrong", 405);
  //   }
  // }
  Future<dynamic> logout() async {
    try {
      Map params = {};
      params["institution_id"] = await storage.read(key: "institution_id");

      dynamic response = await apiServices.getPostAuthApiResponse(
        APIUrl.logoutEndPoint,
        params,
      );
      print(params);
      return response;
    } catch (e) {}
  }
}
