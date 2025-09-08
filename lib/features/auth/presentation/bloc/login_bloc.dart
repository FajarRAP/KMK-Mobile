import 'dart:async';
import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kmk/features/auth/domain/usecases/login_usecase.dart';

import '../../../../core/params/params.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUseCase loginUseCase;

  LoginBloc({required this.loginUseCase}) : super(const LoginState()) {
    on<LoginCheckLoginFormField>(_onCheckLoginFormField);
    on<LoginToggleCheckBoxValue>(_onToggleCheckBoxValue);
    on<LoginTogglePasswordVisibility>(_onTogglePasswordVisibility);
    on<LoginButtonPressed>(_onLoginButtonPressed);
  }

  FutureOr<void> _onCheckLoginFormField(
    LoginCheckLoginFormField event,
    Emitter<LoginState> emit,
  ) {
    if (event.userId.trim().isNotEmpty && event.password.trim().isNotEmpty) {
      emit(state.copyWith(isButtonEnabled: true));
    } else {
      emit(state.copyWith(isButtonEnabled: false));
    }
  }

  FutureOr<void> _onToggleCheckBoxValue(
    LoginToggleCheckBoxValue event,
    Emitter<LoginState> emit,
  ) {
    emit(
      state.copyWith(
        status: LoginStatus.initial,
        isCheckboxChecked: !state.isCheckboxChecked,
      ),
    );
  }

  FutureOr<void> _onTogglePasswordVisibility(
    LoginTogglePasswordVisibility event,
    Emitter<LoginState> emit,
  ) {
    emit(
      state.copyWith(
        status: LoginStatus.initial,
        isPasswordVisible: !state.isPasswordVisible,
      ),
    );
  }

  Future<void> _onLoginButtonPressed(
    LoginButtonPressed event,
    Emitter<LoginState> emit,
  ) async {
    final userId = event.loginParams.userId;
    final password = event.loginParams.password;

    if (userId.isNotEmpty && password.isNotEmpty) {
      emit(state.copyWith(status: LoginStatus.loading));

      final result = await loginUseCase.call(event.loginParams);

      result.fold(
        (failure) {
          log('failure: ${failure.message}');
          emit(
            state.copyWith(
              status: LoginStatus.failure,
              errorMessage: failure.message,
            ),
          );
        },
        (success) {
          log('success: $success');
          emit(
            state.copyWith(
              status: LoginStatus.success,
              successMessage: success,
            ),
          );
        },
      );
    } else {
      //
    }
  }
}
