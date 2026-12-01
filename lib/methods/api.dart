import 'dart:convert';
import 'package:testing/helper/constant.dart';
import 'package:http/http.dart' as http;

final String baseUrl = apiUrl;

class API {
  Map<String, String> header() => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

  Future<http.Response> postRequest({
    required String route,
    required Map<String, dynamic> data,
  }) async {
    String url = baseUrl + route;
    try {
      return await http.post(
        Uri.parse(url),
        body: jsonEncode(data),
        headers: header(),
      );
    } catch (e) {
      print('POST Error: $e');
      rethrow;
    }
  }
}