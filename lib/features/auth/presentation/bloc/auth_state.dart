part of 'auth_bloc.dart';

sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object> get props => [];
}

final class AuthInitial extends AuthState {}

class Login extends AuthState {}

class Logout extends AuthState {}

class GetUser extends AuthState {}

class TokenExpired extends AuthState {}

class LoginLoading extends Login {}

class LoginLoaded extends Login {
  LoginLoaded(this.user);

  final UserEntity user;
}

class LoginError extends Login {
  LoginError(this.failure);

  final Failure failure;
}

class LogoutLoading extends Logout {}

class LogoutLoaded extends Logout {
  LogoutLoaded(this.message);

  final String message;
}

class LogoutError extends Logout {
  LogoutError(this.failure);

  final Failure failure;
}

class GetUserLoading extends GetUser {}

class GetUserLoaded extends GetUser {
  GetUserLoaded(this.user);

  final UserEntity? user;
}

class GetUserError extends GetUser {
  GetUserError(this.failure);

  final Failure failure;
}

class GetUserEmpty extends GetUser {}

class IsRemembered extends AuthState {}

class IsNotRemembered extends AuthState {}

class CheckRememberMeError extends AuthState {}
