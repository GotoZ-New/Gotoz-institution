import 'dart:convert';

import "package:http/http.dart" as http;

class APICall {
  var header = {
    'Content-type': 'application/json',
    'Accept': 'application/json',
  };
  postRequestWithoutAuth(Uri url, Map params) async {
    try {
      var response = await http
          .post(url, body: jsonEncode(params), headers: header)
          .timeout(const Duration(seconds: 20));
      return response;
    } catch (e) {
      return http.Response("Exception", 123);
    }
  }

  getRequestWithoutAuth(Uri urlAddress, {Map? params}) async {
    var response = await http
        .get(
          urlAddress,
          headers: header,
        )
        .timeout(const Duration(seconds: 20));

    return response;
  }
}
