part of 'profile_bloc.dart';

sealed class ProfileState {}

final class ProfileInitial extends ProfileState {}

final class ProfileNavigateToLoginPage extends ProfileState {}

final class ProfileUserDataFailure extends ProfileState {
  final String errorMessage;

  ProfileUserDataFailure({required this.errorMessage});
}

final class ProfileUserDataLoaded extends ProfileState {
  final EmployeeDataEntity userData;

  ProfileUserDataLoaded({required this.userData});
}

class TokenExpiredState extends ProfileState {}
