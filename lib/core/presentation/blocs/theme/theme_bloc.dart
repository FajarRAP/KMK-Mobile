import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../../configs/theme/app_colors.dart';
import '../../../configs/theme/app_theme.dart';

part 'theme_event.dart';
part 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeData> {
  ThemeBloc() : super(AppTheme.lightTheme) {
    on<ChangeThemeEvent>((event, emit) => event.isDarkMode
        ? emit(AppTheme.darkTheme)
        : emit(AppTheme.lightTheme));
  }

  ThemeData get theme => state;
}
