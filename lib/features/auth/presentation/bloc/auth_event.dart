part of 'auth_bloc.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

class LoginEvent extends AuthEvent {
  const LoginEvent({
    required this.userId,
    required this.password,
    required this.rememberMe,
  });

  final String userId;
  final String password;
  final bool rememberMe;

  @override
  List<Object> get props => [userId, password, rememberMe];
}

class LogoutEvent extends AuthEvent {
  const LogoutEvent();
}

class CheckAuthEvent extends AuthEvent {
  const CheckAuthEvent();
}

class GetUserEvent extends AuthEvent {
  const GetUserEvent();
}

class CheckRememberMeEvent extends AuthEvent {
  const CheckRememberMeEvent();
}

class TokenExpiredEvent extends AuthEvent {
  const TokenExpiredEvent();
}

class FetchUserAccessEvent extends AuthEvent {
  const FetchUserAccessEvent();
}
