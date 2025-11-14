part of 'auth_bloc.dart';

sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object> get props => [];
}

final class AuthInitial extends AuthState {}

class Login extends AuthState {
  const Login();
}

class Logout extends AuthState {
  const Logout();
}

class GetUser extends AuthState {
  const GetUser();
}

class TokenExpired extends AuthState {
  const TokenExpired();
}

class LoginLoading extends Login {
  const LoginLoading();
}

class LoginLoaded extends Login {
  const LoginLoaded(this.user);

  final UserEntity user;

  @override
  List<Object> get props => [user];
}

class LoginError extends Login {
  const LoginError(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class LogoutLoading extends Logout {
  const LogoutLoading();
}

class LogoutLoaded extends Logout {
  const LogoutLoaded(this.message);

  final String message;

  @override
  List<Object> get props => [message];
}

class LogoutError extends Logout {
  const LogoutError(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class GetUserLoading extends GetUser {
  const GetUserLoading();
}

class GetUserLoaded extends GetUser {
  const GetUserLoaded(this.user);

  final UserEntity user;

  @override
  List<Object> get props => [user];
}

class GetUserEmpty extends GetUser {
  const GetUserEmpty();
}

class GetUserError extends GetUser {
  const GetUserError(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class CheckingAuthentication extends AuthState {
  const CheckingAuthentication();
}

class Authenticated extends AuthState {
  const Authenticated(this.user);

  final UserEntity user;

  @override
  List<Object> get props => [user];
}

class Unauthenticated extends AuthState {
  const Unauthenticated();
}

class FetchUserAccessLoading extends AuthState {
  const FetchUserAccessLoading();
}

class FetchUserAccessSuccess extends AuthState {
  const FetchUserAccessSuccess(this.userAccessEntity);

  final UserAccessEntity userAccessEntity;

  @override
  List<Object> get props => [userAccessEntity];
}

class FetchUserAccessFailure extends AuthState {
  const FetchUserAccessFailure();
}
