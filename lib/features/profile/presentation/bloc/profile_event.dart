part of 'profile_bloc.dart';

sealed class ProfileEvent {}

final class ProfileLogoutUser extends ProfileEvent {}

final class ProfileGetUserData extends ProfileEvent {}

final class TokenExpiredEvent extends ProfileEvent {}