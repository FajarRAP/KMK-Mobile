part of 'theme_bloc.dart';

sealed class ThemeState extends Equatable {
  const ThemeState();

  @override
  List<Object> get props => [];
}

final class ThemeInitial extends ThemeState {
  const ThemeInitial({required this.appColors});

  final AppColorsInterface appColors;

  ThemeInitial copyWith({AppColorsInterface? appColors}) {
    return ThemeInitial(appColors: appColors ?? this.appColors);
  }
}
