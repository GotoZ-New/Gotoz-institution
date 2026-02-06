import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../constants/api_url.dart';
import '../../../constants/local_storage_constant.dart';
import '../../network/base_api_services.dart';
import '../../network/network_api_service.dart';

class TeacherAttendanceRepo {
  BaseApiServices apiServices = NetworkApiService();
  FlutterSecureStorage storage = const FlutterSecureStorage();

  Future<dynamic> manualScanAttendance(Map params) async {
    try {
      params["institution_id"] = await storage.read(key: "institution_id");

      dynamic response = await apiServices.getPostAuthApiResponse(
          APIUrl.postManualScanTeacher, params);

      return response;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<dynamic> qrScanAttendance(Map params) async {
    try {
      params["institution_id"] = await storage.read(key: "institution_id");

      dynamic response = await apiServices.getPostAuthApiResponse(
          APIUrl.postManualScanTeacher, params);

      return response;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<dynamic> getStudentAttendance({String? classNumber}) async {
    try {
      String? id = await storage.read(key: "institution_id");
      var className = classNumber ??
          await storage.read(key: LocalStorageConstant.classNumber);

      dynamic response = await apiServices.getGetAuthApiResponse(
        APIUrl.getCompleteScanTeacher + id! + "/" + className!,
      );
      log(APIUrl.getCompleteScanTeacher + id + "/" + className);
      return response;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<dynamic> getStudentAttendanceHistory() async {
    try {
      String? id = await storage.read(key: "institution_id");
      String? classId = await storage.read(key: LocalStorageConstant.classId);

      dynamic response = await apiServices.getGetAuthApiResponse(
        APIUrl.getAttendanceHistoryTeacher + id! + "/" + classId!,
      );

      return response;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<dynamic> getSpecificDateStudentAttendanceHistory(String dateId) async {
    try {
      String? id = await storage.read(key: "institution_id");
      dynamic response = await apiServices.getGetAuthApiResponse(
        APIUrl.getSpecificDateStudentHistory + id! + "/" + dateId,
      );

      return response;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<dynamic> postStudentAttendance(Map params) async {
    try {
      params["institution_id"] = await storage.read(key: "institution_id");

      dynamic response = await apiServices.getPostAuthApiResponse(
          APIUrl.postCompleteScanTeacher, params);

      return response;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<dynamic> getSpecificStudentAttendanceHistory(
      String date, String studentId) async {
    try {
      String? id = await storage.read(key: "institution_id");

      dynamic response = await apiServices.getGetAuthApiResponse(
        APIUrl.getSpecificStudentHistory + id! + "/" + studentId + "/" + date,
      );

      return response;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<dynamic> getSearchableClassData() async {
    String? id = await storage.read(key: "institution_id");
    try {
      dynamic response = await apiServices.getGetAuthApiResponse(
        APIUrl.searchableField + id.toString(),
      );
      return response;
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
