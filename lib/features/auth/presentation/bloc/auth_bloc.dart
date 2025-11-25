import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../domain/entities/user_access_entity.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/fetch_user_access_use_case.dart';
import '../../domain/usecases/get_remember_me_use_case.dart';
import '../../domain/usecases/get_user_from_local_use_case.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required FetchUserAccessUseCase fetchUserAccessUseCase,
    required GetRememberMeUseCase getRememberMeUseCase,
    required GetUserFromLocalUseCase getUserFromLocalUseCase,
    required LoginUseCase loginUseCase,
    required LogoutUseCase logoutUseCase,
  }) : _fetchUserAccessUseCase = fetchUserAccessUseCase,
       _getRememberMeUseCase = getRememberMeUseCase,
       _getUserFromLocalUseCase = getUserFromLocalUseCase,
       _loginUseCase = loginUseCase,
       _logoutUseCase = logoutUseCase,
       super(AuthInitial()) {
    on<FetchUserAccessEvent>(_fetchUserAccessEvent);
    on<CheckAuthEvent>(_checkAuth);
    on<GetUserEvent>(_getUserFromLocal);
    on<LoginEvent>(_login);
    on<LogoutEvent>(_logout);
    on<TokenExpiredEvent>(_tokenExpired);
  }

  final FetchUserAccessUseCase _fetchUserAccessUseCase;
  final GetRememberMeUseCase _getRememberMeUseCase;
  final GetUserFromLocalUseCase _getUserFromLocalUseCase;
  final LoginUseCase _loginUseCase;
  final LogoutUseCase _logoutUseCase;

  late UserEntity user;
  UserAccessEntity? userAccess;

  FutureOr<void> _checkAuth(
    CheckAuthEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(const CheckingAuthentication());
    var isRemembered = false;

    final checkRememberMe = await _getRememberMeUseCase(NoParams());
    checkRememberMe.fold((_) => null, (r) => isRemembered = r ?? false);

    log('isRemembered: $isRemembered');

    if (!isRemembered) {
      await _logoutUseCase();
      return emit(const Unauthenticated());
    }

    final (getUser, getUserAccess) = await (
      _getUserFromLocalUseCase(NoParams()),
      _fetchUserAccessUseCase(NoParams()),
    ).wait;

    getUser.fold(
      (_) => emit(const Unauthenticated()),
      (user) => user == null
          ? emit(const Unauthenticated())
          : emit(Authenticated(this.user = user)),
    );
    getUserAccess.fold(
      (_) => emit(const FetchUserAccessFailure()),
      (r) => emit(FetchUserAccessSuccess(this.userAccess = r)),
    );
  }

  FutureOr<void> _getUserFromLocal(
    GetUserEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(const GetUserLoading());

    final result = await _getUserFromLocalUseCase(NoParams());

    result.fold(
      (failure) => emit(GetUserError(failure)),
      (user) => user == null
          ? emit(const GetUserEmpty())
          : emit(GetUserLoaded(this.user = user)),
    );
  }

  FutureOr<void> _login(LoginEvent event, Emitter<AuthState> emit) async {
    emit(const LoginLoading());

    final params = LoginUseCaseParams(
      userId: event.userId,
      password: event.password,
      rememberMe: event.rememberMe,
    );
    final result = await _loginUseCase(params);

    result.fold(
      (failure) => emit(LoginError(failure)),
      (user) => emit(LoginLoaded(this.user = user)),
    );
  }

  FutureOr<void> _logout(LogoutEvent event, Emitter<AuthState> emit) async {
    emit(const LogoutLoading());

    final result = await _logoutUseCase();

    result.fold(
      (failure) => emit(LogoutError(failure)),
      (message) => emit(LogoutLoaded(message)),
    );
  }

  FutureOr<void> _tokenExpired(
    TokenExpiredEvent event,
    Emitter<AuthState> emit,
  ) async => emit(const TokenExpired());

  Future<void> _fetchUserAccessEvent(
    FetchUserAccessEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(const FetchUserAccessLoading());
    final result = await _fetchUserAccessUseCase(NoParams());

    result.fold(
      (failure) => emit(const FetchUserAccessFailure()),
      (userAccess) =>
          emit(FetchUserAccessSuccess(this.userAccess = userAccess)),
    );
  }
}
