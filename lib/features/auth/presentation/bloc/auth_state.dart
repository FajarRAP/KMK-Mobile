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

  @override
  List<Object> get props => [user];
}

class LoginError extends Login {
  LoginError(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class LogoutLoading extends Logout {}

class LogoutLoaded extends Logout {
  LogoutLoaded(this.message);

  final String message;

  @override
  List<Object> get props => [message];
}

class LogoutError extends Logout {
  LogoutError(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class GetUserLoading extends GetUser {}

class GetUserLoaded extends GetUser {
  GetUserLoaded(this.user);

  final UserEntity user;

  @override
  List<Object> get props => [user];
}

class GetUserEmpty extends GetUser {}

class GetUserError extends GetUser {
  GetUserError(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class CheckingAuthentication extends AuthState {}

class Authenticated extends AuthState {
  Authenticated(this.user);

  final UserEntity user;

  @override
  List<Object> get props => [user];
}

class Unauthenticated extends AuthState {}

class FetchUserAccessLoading extends AuthState {}

class FetchUserAccessSuccess extends AuthState {
  final UserAccessEntity userAccessEntity;

  FetchUserAccessSuccess(this.userAccessEntity);

  @override
  List<Object> get props => [userAccessEntity];
}

class FetchUserAccessFailure extends AuthState {}
