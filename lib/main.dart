import 'package:bloc_test/logic/auth/auth_bloc.dart';
import 'package:bloc_test/logic/counter/counter_bloc.dart';
import 'package:bloc_test/logic/employee_attendance/employee_bloc.dart';
import 'package:bloc_test/sceens/splash_screen.dart';
import 'package:bloc_test/services/auth_service.dart';
import 'package:bloc_test/services/check_in_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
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
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
