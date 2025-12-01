import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:bloc_test/constants/constants.dart';
import 'package:bloc_test/model/employee_check_in_model.dart';
import 'package:bloc_test/model/employee_status_model.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CheckInService {
  final dio = Dio();

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  String decodeBase64Token(String encoded) {
    final bytes = base64Decode(encoded);
    return utf8.decode(bytes);
  }

  Future<String> imageToBase64(File img) async {
    try {
      final bytes = await img.readAsBytes();

      return base64Encode(bytes);
    } catch (e) {
      log("Error converting image to base64: $e");
      rethrow;
    }
  }

  Future<EmployeeCheckInModel> checkInOrOut(
    EmployeeCheckInModel employee,
  ) async {
    try {
      final token = await getToken();
      final decoded = decodeBase64Token(token!);

      log("Using token: $token");
      final response = await dio.post(
        Constants.checkInOutUrl,
        options: Options(
          headers: {
            "Content-Type": "application/json",
            'Authorization': 'token $decoded',
          },
        ),
        data: employee.toJson(),
      );

      log("${response.statusCode}");
      log("${response.data}");

      final responseData = response.data;
      if (responseData is Map &&
          responseData.containsKey('message') &&
          responseData['message'] is Map &&
          responseData['message']['success'] == false) {
        final errorMessage =
            responseData['message']['message']?.toString() ??
            '${employee.logType} failed';
        log("${employee.logType} Failed: $errorMessage");
        throw Exception(errorMessage);
      }

      log("${employee.logType} Success");
      return EmployeeCheckInModel.fromJson(responseData);
    } catch (e) {
      log("${employee.logType} Error: $e");
      rethrow;
    }
  }

  Future<EmployeeStatusModel> getStatus() async {
    try {
      final token = await getToken();
      final decoded = decodeBase64Token(token!);

      final response = await dio.get(
        Constants.statusUrl,
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Authorization": "token $decoded",
          },
        ),
      );

      if (response.statusCode == 200) {
        log("STATUS RESPONSE: ${response.data}");
        return EmployeeStatusModel.fromJson(response.data);
      } else {
        throw Exception("Failed to fetch status");
      }
    } catch (e) {
      log("Status Error: $e");
      rethrow;
    }
  }
}
