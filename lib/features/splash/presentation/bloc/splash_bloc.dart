import 'dart:async';
import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kmk/features/auth/domain/usecases/get_access_credentials_usecase.dart';

part 'splash_event.dart';
part 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final GetAccessCredentialsUseCase getAccessCredentialsUseCase;

  SplashBloc({required this.getAccessCredentialsUseCase})
    : super(SplashInitial()) {
    on<SplashRefreshAccessCredentials>(_onRefreshUserAccessCredentials);
  }

  Future<void> _onRefreshUserAccessCredentials(
    SplashRefreshAccessCredentials event,
    Emitter<SplashState> emit,
  ) async {
    final result = await getAccessCredentialsUseCase.call();

    result.fold(
      (failure) {
        log('onRefreshUserAccessCredentials: ${failure.message}');
        emit(SplashTokenExpired());
      },
      (success) {
        log('success: $success');
        emit(SplashAccessCredentialsRefreshed());
      },
    );
  }
}
