
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';

class ApiService extends GetxService {
  String token = '';

  Map<String, String> get headers => {
    'Content-Type': 'application/json',
    if (token.isNotEmpty)
      'Authorization': 'Bearer $token',
  };

  Future<Map<String, dynamic>> getData(String url) async {
    final response = await http.get(
      Uri.parse(url),
      headers: headers,
    ).timeout(const Duration(seconds: 20));

    return handleResponse(response);
  }

  Future<Map<String, dynamic>> postData(
    String url,
    Map<String, dynamic> body,
  ) async {
    final response = await http.post(
      Uri.parse(url),
      headers: headers,
      body: jsonEncode(body),
    ).timeout(const Duration(seconds: 20));

    return handleResponse(response);
  }

  Future<Map<String, dynamic>> deleteData(String url) async {
    final response = await http.delete(
      Uri.parse(url),
      headers: headers,
    ).timeout(const Duration(seconds: 20));

    return handleResponse(response);
  }

  Map<String, dynamic> handleResponse(
    http.Response response,
  ) {
    final data = jsonDecode(response.body);

    if (response.statusCode >= 200 &&
        response.statusCode < 300 &&
        data['success'] == true) {
      return data;
    } else {
      throw Exception(
        data['message'] ?? 'Something went wrong',
      );
    }
  }
}
