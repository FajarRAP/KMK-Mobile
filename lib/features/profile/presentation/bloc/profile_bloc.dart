import 'dart:async';
import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/domain/entities/employee_data_entity.dart';
import '../../../auth/domain/usecases/logout_usecase.dart';
import '../../domain/usecases/get_user_data_usecase.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetUserDataUseCase getUserDataUseCase;
  final LogoutUseCase logoutUsecase;

  ProfileBloc({
    required this.getUserDataUseCase,
    required this.logoutUsecase,
  }) : super(ProfileInitial()) {
    on<ProfileGetUserData>(_onGetUserData);
    on<ProfileLogoutUser>(_onLogoutUser);
    on<TokenExpiredEvent>(_onTokenExpired);
  }

  late EmployeeDataEntity userData;

  Future<void> _onGetUserData(
    ProfileGetUserData event,
    Emitter<ProfileState> emit,
  ) async {
    final result = getUserDataUseCase.call();

    result.fold(
      (failure) {
        emit(ProfileUserDataFailure(errorMessage: failure.message));
      },
      (userData) {
        emit(ProfileUserDataLoaded(userData: this.userData = userData));
      },
    );
  }

  Future<void> _onLogoutUser(
    ProfileLogoutUser event,
    Emitter<ProfileState> emit,
  ) async {
    final result = await logoutUsecase.call();

    result.fold(
      (failure) {
        //
      },
      (success) {
        log('r: $success');
        emit(ProfileNavigateToLoginPage());
      },
    );
  }

  FutureOr<void> _onTokenExpired(
    TokenExpiredEvent event,
    Emitter<ProfileState> emit,
  ) async =>
      emit(TokenExpiredState());
}
