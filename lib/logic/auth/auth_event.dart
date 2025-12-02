// import 'package:flutter/widgets.dart';

// abstract class AuthEvent {}

// class Login extends AuthEvent{
//   final String userName;
//   final String password;

//   Login({required this.userName,required this.password});
// }

// class LogoutEvent extends AuthEvent{
//   final BuildContext context;

//   LogoutEvent({required this.context});
// }

part of 'auth_bloc.dart';

@freezed

sealed class AuthEvent with _$AuthEvent{

  const factory AuthEvent.login(final String userName,
  final String password) = LoginEvent;

  const factory AuthEvent.logout(
    
  ) = LogoutEvent;
}

