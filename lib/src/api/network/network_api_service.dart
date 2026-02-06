import 'dart:convert';
import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

import 'base_api_services.dart';

class NetworkApiService extends BaseApiServices {
  var storage = const FlutterSecureStorage();

  var header = {
    'Content-type': 'application/json',
    'Accept': 'application/json',
  };
  @override
  Future getGetApiResponse(String url) async {
    dynamic responseJson;
    try {
      final response = await http.get(Uri.parse(url));
      responseJson = returnResponse(response);
    } on SocketException {
      return http.Response("No Internet", 111);
    }

    return responseJson;
  }

  @override
  Future getPostApiResponse(String url, dynamic data) async {
    dynamic responseJson;
    try {
      Response response =
          await post(Uri.parse(url), headers: header, body: jsonEncode(data));

      responseJson = returnResponse(response);
    } on SocketException {
      return http.Response("No Internet", 111);
    }

    return responseJson;
  }

  dynamic returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        return response;
      case 404:
        return response;
      case 400:
        return response;
      case 500:
      case 403:
        return response;
      default:
        return response;
    }
  }

  @override
  Future getPostAuthApiResponse(String url, dynamic data) async {
    dynamic responseJson;
    try {
      var token = await storage.read(key: "access_token");

      header["Authorization"] = "Bearer $token";

      Response response =
          await post(Uri.parse(url), headers: header, body: jsonEncode(data));

      responseJson = returnResponse(response);
    } on SocketException {
      return http.Response("No Internet", 111);
    }

    return responseJson;
  }

  @override
  Future getGetAuthApiResponse(String url) async {
    dynamic responseJson;
    try {
      var token = await storage.read(key: "access_token");

      header["Authorization"] = "Bearer $token";

      Response response = await get(
        Uri.parse(url),
        headers: header,
      );

      responseJson = returnResponse(response);
    } on SocketException {
      return http.Response("No Internet", 111);
    }

    return responseJson;
  }
}
