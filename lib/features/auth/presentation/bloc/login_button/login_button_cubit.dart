import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kmk/features/auth/presentation/bloc/login_button/login_button_state.dart';

class LoginButtonCubit extends Cubit<LoginButtonState> {
  LoginButtonCubit() : super(InitialState());

  void validate(String email, String password) {
    if (email.isEmpty || password.isEmpty) {
      emit(LoginValidationError());
    }
    emit(LoginValidationSuccess());
  }

  void checkFields(String email, String password) {
    final isEnabled = email.trim().isNotEmpty && password.trim().isNotEmpty;
    if (isEnabled) {
      emit(ButtonEnabled());
    } else {
      emit(ButtonDisabled());
    }
  }
}
