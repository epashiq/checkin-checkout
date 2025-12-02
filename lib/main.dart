import 'package:bloc_test/logic/auth/auth_bloc.dart';
import 'package:bloc_test/logic/check-in_out/check_in_out_bloc.dart';
import 'package:bloc_test/logic/counter/counter_bloc.dart';
import 'package:bloc_test/logic/employee_attendance/employee_bloc.dart';
import 'package:bloc_test/logic/profile/profile_bloc.dart';
import 'package:bloc_test/model/auth_model.dart';
import 'package:bloc_test/sceens/profile_screen.dart';
import 'package:bloc_test/sceens/splash_screen.dart';
import 'package:bloc_test/services/auth_hive_service.dart';
import 'package:bloc_test/services/auth_service.dart';
import 'package:bloc_test/services/check_in_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(MessageAdapter());

  await Hive.openBox('userBox');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => CounterBloc()),
        BlocProvider(create: (context) => AuthBloc(AuthService())),
        BlocProvider(create: (context) => EmployeeBloc(CheckInService())),
        BlocProvider(create: (context) => CheckInOutBloc(CheckInService())),
        BlocProvider(create: (context) => ProfileBloc(AuthHiveService())),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const ProfileScreen(),
      ),
    );
  }
}
