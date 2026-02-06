import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../constants/api_url.dart';
import '../../network/base_api_services.dart';
import '../../network/network_api_service.dart';

class LocationRepository {
  BaseApiServices apiServices = NetworkApiService();
  FlutterSecureStorage storage = const FlutterSecureStorage();

  Future<dynamic> updateLocation(Map params) async {
    try {
      params["institution_id"] = await storage.read(key: "institution_id");
      params["bus_id"] = await storage.read(key: "bus_id");

      dynamic response = await apiServices.getPostAuthApiResponse(
          APIUrl.updateLocationEndPoint, params);
      
      return response;
    } catch (e) {
      
    }
  }

  Future<dynamic> sliderUpdate(Map params) async {
    try {
      params["institution_id"] = await storage.read(key: "institution_id");
      var id = await storage.read(key: "bus_id");
      var busId = int.parse(id!);
      params["bus_id"] = busId;
      
      
      dynamic response = await apiServices.getPostAuthApiResponse(
          APIUrl.getBusStatusChange, params);
      return response;
    } catch (e) {}
  }

  Future<dynamic> nextLocation(Map params) async {
    try {
      params["institution_id"] = await storage.read(key: "institution_id");
      var id = await storage.read(key: "bus_id");
      var busId = int.parse(id!);
      params["bus_id"] = busId;

      dynamic response = await apiServices.getPostAuthApiResponse(
          APIUrl.changeNextLocation, params);
      return response;
    } catch (e) {}
  }
//   {
//   "institution_id": "INS001",
//   "bus_id": 2,
//   "stop_id": 1
// }
}
