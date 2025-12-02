// import 'package:bloc_test/model/auth_model.dart';
// import 'package:hive/hive.dart';

// class AuthHiveService {
//   static const String boxName = "userBox";

//   Future<Box> box() async {
//     return Hive.box(boxName);
//   }

//   Future<void> saveUserDetails(Message user) async {
//     final userBox = await box();

//     final data = {
//       'name': user.name,
//       'designation': user.designation,
//       'reports_to': user.reportsTo,
//       'department': user.department,
//       'date_of_birth': user.dateOfBirth!.toIso8601String(),
//       'date_of_joining': user.dateOfJoining!.toIso8601String(),
//     };

//     await userBox.put('profile', data);
//   }

//   Future<Map?> getSavedProfile() async {
//     final userBox = await box();
//     return userBox.get("profile");
//   }
// }


import 'package:bloc_test/model/auth_model.dart';
import 'package:hive/hive.dart';

class AuthHiveService {
  static const String boxName = "userBox";

  Box get userBox => Hive.box(boxName);

  Future<void> saveUserDetails(Message user) async {
    await userBox.put('profile', {
      'name': user.name,
      'designation': user.designation,
      'reports_to': user.reportsTo,
      'department': user.department,
      'date_of_birth': user.dateOfBirth?.toIso8601String(),
      'date_of_joining': user.dateOfJoining?.toIso8601String(),
    });
  }

  Future<Map?> getSavedProfile() async {
    return userBox.get("profile");
  }
}

