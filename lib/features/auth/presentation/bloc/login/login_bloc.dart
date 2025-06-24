import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kmk/core/params/params.dart';
import 'package:kmk/features/auth/domain/usecases/login_usecase.dart';
import 'package:kmk/service_locator.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<AuthEvent, AuthState> {
  LoginBloc() : super(AuthInitial()) {
    on<Login>((event, emit) async {
      try {
        emit(LoginLoading());

        final result = await sl<LoginUseCase>().call(params: event.data);

        result.fold((l) {}, (r) {});
      } catch (e) {
        emit(LoginFailure(message: e.toString()));
      }
    });
  }
}
