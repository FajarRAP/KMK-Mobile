import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeModeSwitchCubit extends Cubit<bool> {
  ThemeModeSwitchCubit() : super(true);

  void changeSwitchValue(bool newValue) => emit(newValue);
}
