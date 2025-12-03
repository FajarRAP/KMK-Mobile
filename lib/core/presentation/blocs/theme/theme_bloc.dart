import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../../configs/theme/app_colors.dart';
import '../../../domain/usecases/cache_theme_mode_use_case.dart';
import '../../../domain/usecases/clear_theme_mode_use_case.dart';
import '../../../domain/usecases/get_theme_mode_use_case.dart';
import '../../../params/params.dart';

part 'theme_event.dart';
part 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeMode> {
  ThemeBloc({
    required CacheThemeModeUseCase cacheThemeModeUseCase,
    required ClearThemeModeUseCase clearThemeModeUseCase,
    required GetThemeModeUseCase getThemeModeUseCase,
  })  : _cacheThemeModeUseCase = cacheThemeModeUseCase,
        _clearThemeModeUseCase = clearThemeModeUseCase,
        _getThemeModeUseCase = getThemeModeUseCase,
        super(ThemeMode.light) {
    on<ChangeThemeEvent>(_changeTheme);

    on<GetThemeModeEvent>(_getThemeMode);
    on<ResetThemeEvent>(_resetTheme);
  }

  ThemeMode get theme => state;
  bool get isDarkMode => state == ThemeMode.dark;

  final CacheThemeModeUseCase _cacheThemeModeUseCase;
  final ClearThemeModeUseCase _clearThemeModeUseCase;
  final GetThemeModeUseCase _getThemeModeUseCase;

  FutureOr<void> _changeTheme(ChangeThemeEvent event, Emitter emit) async {
    emit(this.isDarkMode ? ThemeMode.light : ThemeMode.dark);

    final result = await _cacheThemeModeUseCase(this.isDarkMode);

    result.fold(
      (l) => emit(ThemeMode.light),
      (_) => null,
    );
  }

  FutureOr<void> _getThemeMode(GetThemeModeEvent event, Emitter emit) async {
    final result = await _getThemeModeUseCase(NoParams());

    result.fold(
      (l) => emit(ThemeMode.light),
      (r) => emit(r ? ThemeMode.dark : ThemeMode.light),
    );
  }

  FutureOr<void> _resetTheme(
      ResetThemeEvent event, Emitter<ThemeMode> emit) async {
    emit(ThemeMode.light);
    await _clearThemeModeUseCase(NoParams());
  }
}
