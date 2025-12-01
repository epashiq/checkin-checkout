abstract class AuthEvent {}

class Login extends AuthEvent{
  final String userName;
  final String password;

  Login({required this.userName,required this.password});
}

class LogoutEvent extends AuthEvent{}