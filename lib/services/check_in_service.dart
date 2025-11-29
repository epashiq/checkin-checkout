import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:bloc_test/model/employee_check_in_model.dart';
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

  // Future<EmployeeCheckInModel> checkIn(EmployeeCheckInModel employee) async {
  //   try {
  //     final token = await getToken();
  //     final decoded = decodeBase64Token(token!);

  //     log(token.toString());
  //     final response = await dio.post(
  //       'https://disa-uat.m.frappe.cloud/api/method/disa_backend.api.v1.employee.employee_checkin',
  //       options: Options(
  //         headers: {
  //           "Content-Type": "application/json",
  //           "Authorization": "token $decoded",
  //         },
  //       ),

  //       data: employee.toJson(),
  //     );

  //     if (response.statusCode == 200) {
  //       log(response.statusCode.toString());
  //       log(response.data.toString());
  //       log("Check In Success");
  //       return EmployeeCheckInModel.fromJson(response.data);
  //     } else {
  //       throw Exception("Check In Failed: ${response.statusCode}");
  //     }
  //   } catch (e) {
  //     log("Check In Error 1: $e");
  //     throw Exception(e);
  //   }
  // }

  // Future<EmployeeCheckInModel> checkOut(EmployeeCheckInModel employee) async {
  //   try {
  //     final token = await getToken();
  //     final decoded = decodeBase64Token(token!);

  //     log("Using token: $token");
  //     final response = await dio.post(
  //       'https://disa-uat.m.frappe.cloud/api/method/disa_backend.api.v1.employee.employee_checkin',
  //       options: Options(
  //         headers: {
  //           "Content-Type": "application/json",
  //           'Authorization': 'token $decoded',
  //         },
  //       ),
  //       data: employee.toJson(),
  //     );

  //     if (response.statusCode == 200) {
  //       log(response.statusCode.toString());
  //       log(response.data.toString());
  //       log("Check Out Success");
  //       return EmployeeCheckInModel.fromJson(response.data);
  //     } else {
  //       throw Exception("Check Out Failed: ${response.statusCode}");
  //     }
  //   } catch (e) {
  //     log("Check Out Error: $e");
  //     throw Exception();
  //   }
  // }

  Future<String> imageToBase64(File img) async {
    try {
      final bytes = await img.readAsBytes();

      return base64Encode(bytes);
    } catch (e) {
      log("Error converting image to base64: $e");
      rethrow;
    }
  }



Future<EmployeeCheckInModel> checkIn(EmployeeCheckInModel employee) async {
  try {
    final token = await getToken();
    final decoded = decodeBase64Token(token!);

    log(token.toString());
    final response = await dio.post(
      'https://disa-uat.m.frappe.cloud/api/method/disa_backend.api.v1.employee.employee_checkin',
      options: Options(
        headers: {
          "Content-Type": "application/json",
          "Authorization": "token $decoded",
        },
      ),
      data: employee.toJson(),
    );

    if (response.statusCode == 200) {
      log(response.statusCode.toString());
      log(response.data.toString());
      
      final responseData = response.data;
      if (responseData is Map && responseData.containsKey('message')) {
        final message = responseData['message'];
        if (message is Map && message['success'] == false) {
          final errorMessage = message['message']?.toString() ?? 'Check In failed';
          log("Check In Failed: $errorMessage");
          throw Exception(errorMessage);
        }
      }
      
      log("Check In Success");
      return EmployeeCheckInModel.fromJson(response.data);
    } else {
      throw Exception("Check In Failed: ${response.statusCode}");
    }
  } catch (e) {
    log("Check In Error 1: $e");
    rethrow;
  }
}

Future<EmployeeCheckInModel> checkOut(EmployeeCheckInModel employee) async {
  try {
    final token = await getToken();
    final decoded = decodeBase64Token(token!);

    log("Using token: $token");
    final response = await dio.post(
      'https://disa-uat.m.frappe.cloud/api/method/disa_backend.api.v1.employee.employee_checkin',
      options: Options(
        headers: {
          "Content-Type": "application/json",
          'Authorization': 'token $decoded',
        },
      ),
      data: employee.toJson(),
    );

    if (response.statusCode == 200) {
      log(response.statusCode.toString());
      log(response.data.toString());
      
      final responseData = response.data;
      if (responseData is Map && responseData.containsKey('message')) {
        final message = responseData['message'];
        if (message is Map && message['success'] == false) {
          final errorMessage = message['message']?.toString() ?? 'Check Out failed';
          log("Check Out Failed: $errorMessage");
          throw Exception(errorMessage);
        }
      }
      
      log("Check Out Success");
      return EmployeeCheckInModel.fromJson(response.data);
    } else {
      throw Exception("Check Out Failed: ${response.statusCode}");
    }
  } catch (e) {
    log("Check Out Error: $e");
    rethrow;
  }
}


  Future<EmployeeCheckInModel> getStatus() async {
    final token = await getToken();
    final decoded = decodeBase64Token(token!);

    try {
      final response = await dio.get(
        'https://disa-uat.m.frappe.cloud//api/method/disa_backend.api.v1.employee.get_checkin_status',
        options: Options(
          headers: {
            "Content-Type": "application/json",
            'Authorization': 'token $decoded',
          },
        ),
      );
      if (response.statusCode == 200) {
        return EmployeeCheckInModel.fromJson(response.data);
      } else {
        throw Exception();
      }
    } catch (e) {
      log(e.toString());
      throw Exception();
    }
  }
}
