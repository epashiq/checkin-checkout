
import 'dart:developer';
import 'package:bloc_test/constants/constants.dart';
import 'package:bloc_test/model/auth_model.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  final dio = Dio();

  Future<AuthModel> login(String username, String password) async {
    try {
      final response = await dio.post(
        Constants.loginUrl,
        options: Options(headers: {"Content-Type": "application/json"}),
        data: {'username': username, 'password': password},
      );

      if (response.statusCode == 200) {
        log(response.data.toString());
        final authModel = AuthModel.fromJson(response.data);

        if (authModel.message?.token != null) {
          await saveToken(authModel.message!.token!);
        }

        return authModel;
      } else {
        throw Exception(
          'Login failed with status code: ${response.statusCode}',
        );
      }
    } catch (e) {
      log('Login failed $e');
      throw Exception(e);
    }
  }

  Future<void> saveToken(String token) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_token', token);
      log('Token saved successfully $token');
    } catch (e) {
      log('Failed to save token: $e');
    }
  }

  Future<String?> getToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString('auth_token');
    } catch (e) {
      log('Failed to get token: $e');
      return null;
    }
  }

  Future<void> logout() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('auth_token');
      log(' logout successfully');
    } catch (e) {
      log('Logout failed, Failed to remove token: $e');
    }
  }


 

  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }
}
