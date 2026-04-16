import 'dart:developer';
import 'package:dio/dio.dart';

class Api {
  final Dio _dio = Dio();

  /// Get
  Future<dynamic> get({required String url, String? token}) async {
    Map<String, dynamic> headers = {};
    if (token != null) headers.addAll({"Authorization": "Bearer $token"});

    try {
      Response response = await _dio.get(
        url,
        options: Options(headers: headers),
      );
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception("Problem with status code ${response.statusCode}");
      }
    } on DioException catch (e) {
      throw Exception(
        "Problem with status code ${e.response?.statusCode} with body ${e.response?.data}",
      );
    }
  }

  /// Post
  Future<dynamic> post({
    required String url,
    dynamic body,
    String? token,
  }) async {
    Map<String, dynamic> headers = {};
    if (token != null) headers.addAll({"Authorization": "Bearer $token"});

    try {
      Response response = await _dio.post(
        url,
        data: body,
        options: Options(headers: headers),
      );
      if (response.statusCode == 201 || response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception(
          "Problem with status code ${response.statusCode} with body ${response.data}",
        );
      }
    } on DioException catch (e) {
      throw Exception(
        "Problem with status code ${e.response?.statusCode} with body ${e.response?.data}",
      );
    }
  }

  /// Put
  Future<dynamic> put({
    required String url,
    dynamic body,
    String? token,
  }) async {
    Map<String, dynamic> headers = {
      "Content-Type": "application/x-www-form-urlencoded",
    };
    if (token != null) headers.addAll({"Authorization": "Bearer $token"});

    log("url = $url body = $body token= $token");

    try {
      Response response = await _dio.put(
        url,
        data: body,
        options: Options(headers: headers),
      );
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception(
          "Problem with status code ${response.statusCode} with body ${response.data}",
        );
      }
    } on DioException catch (e) {
      throw Exception(
        "Problem with status code ${e.response?.statusCode} with body ${e.response?.data}",
      );
    }
  }

  /// Delete
  Future<dynamic> delete({required String url, String? token}) async {
    Map<String, dynamic> headers = {};
    if (token != null) headers.addAll({"Authorization": "Bearer $token"});

    try {
      Response response = await _dio.delete(
        url,
        options: Options(headers: headers),
      );
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception("Problem with status code ${response.statusCode}");
      }
    } on DioException catch (e) {
      throw Exception(
        "Problem with status code ${e.response?.statusCode} with body ${e.response?.data}",
      );
    }
  }
}
