import 'dart:async';
import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kmk/features/auth/domain/usecases/get_access_credentials_usecase.dart';
import 'package:kmk/features/auth/domain/usecases/get_access_token_usecase.dart';
import 'package:kmk/features/auth/domain/usecases/get_remember_me_usecase.dart';

part 'splash_event.dart';
part 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final GetAccessCredentialsUseCase getAccessCredentialsUseCase;
  final GetAccessTokenUseCase getAccessTokenUseCase;
  final GetRememberMeUseCase getRememberMeUseCase;

  SplashBloc({
    required this.getAccessCredentialsUseCase,
    required this.getAccessTokenUseCase,
    required this.getRememberMeUseCase,
  }) : super(SplashInitial()) {
    on<SplashRefreshAccessCredentials>(_onRefreshUserAccessCredentials);
  }

  Future<void> _onRefreshUserAccessCredentials(
    SplashRefreshAccessCredentials event,
    Emitter<SplashState> emit,
  ) async {
    final isRememberMe = getRememberMeUseCase.call();

    if (isRememberMe == null || !isRememberMe) {
      emit(SplashIsNotRemembered());
      return;
    }

    final accessToken = getAccessTokenUseCase.call();

    final result = await getAccessCredentialsUseCase.call(accessToken);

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
