part of 'splash_bloc.dart';

sealed class SplashEvent {}

final class SplashCheckAuthenticationStatus extends SplashEvent {}

final class SplashRefreshAccessCredentials extends SplashEvent {}
