part of 'splash_bloc.dart';

sealed class SplashState {}

final class SplashInitial extends SplashState {}

final class SplashAccessCredentialsRefreshed extends SplashState {}

final class SplashTokenExpired extends SplashState {}

final class SplashIsNotRemembered extends SplashState {}
