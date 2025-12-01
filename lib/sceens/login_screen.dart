import 'package:bloc_test/logic/auth/auth_bloc.dart';
import 'package:bloc_test/logic/auth/auth_event.dart';
import 'package:bloc_test/logic/auth/auth_state.dart';
import 'package:bloc_test/sceens/employee_attendance_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  bool obscureText = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextFormField(
              controller: usernameController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                hintText: 'Username',
                suffixIcon: Icon(
                  Icons.person,
                  color: Colors.black,
                  shadows: [Shadow(color: Colors.black45)],
                ),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: passwordController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                hintText: 'Password',
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      obscureText = !obscureText;
                    });
                  },
                  icon: Icon(
                    obscureText ? Icons.visibility_off : Icons.visibility,
                  ),
                ),
              ),
            ),
            SizedBox(height: 15),
            SizedBox(
              height: 50,
              width: double.infinity,
              child: BlocConsumer<AuthBloc, AuthState>(
                listener: (context, state) {
                  if (state.token != null) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CheckInCheckOutPage(),
                      ),
                    );

                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text('Login succesful')));
                  } else if (!state.isLoading && state.user == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Login failed! Invalid username or password',
                        ),
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  return ElevatedButton(
                    onPressed: state.isLoading
                        ? null
                        : () {
                            context.read<AuthBloc>().add(
                              Login(
                                userName: usernameController.text.trim(),
                                password: passwordController.text.trim(),
                              ),
                            );
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                    ),
                    child: state.isLoading
                        ? CircularProgressIndicator(strokeWidth: 1)
                        : Text('Login'),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
