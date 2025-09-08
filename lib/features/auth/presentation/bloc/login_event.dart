part of 'login_bloc.dart';

sealed class LoginEvent {}

final class LoginButtonPressed extends LoginEvent {
  final LoginParams loginParams;

  LoginButtonPressed(this.loginParams);
}

final class LoginCheckLoginFormField extends LoginEvent {
  final String userId;
  final String password;

  LoginCheckLoginFormField(this.userId, this.password);
}

final class LoginToggleCheckBoxValue extends LoginEvent {}

final class LoginTogglePasswordVisibility extends LoginEvent {}
