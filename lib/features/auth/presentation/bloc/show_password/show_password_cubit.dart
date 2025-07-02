import 'package:flutter_bloc/flutter_bloc.dart';

class ShowPasswordButtonCubit extends Cubit<bool> {
  ShowPasswordButtonCubit() : super(true);

  void updateObscureText(bool value) => emit(value);
}
