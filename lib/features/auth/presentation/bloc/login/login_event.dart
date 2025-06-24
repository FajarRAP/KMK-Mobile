part of 'login_bloc.dart';

sealed class AuthEvent {
  const AuthEvent();
}

class Login extends AuthEvent {
  final LoginParams data;

  const Login({required this.data});
}
