import 'package:flutter/material.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    primaryColor: AppColors.primaryPurple,
    scaffoldBackgroundColor: AppColors.lightBackground,
    fontFamily: 'Inter',
    brightness: Brightness.light,
    listTileTheme: const ListTileThemeData(horizontalTitleGap: 0),
  );

  static final darkTheme = ThemeData(
    primaryColor: AppColors.primaryPurple,
    scaffoldBackgroundColor: AppColors.darkBackground,
    fontFamily: 'Inter',
    brightness: Brightness.dark,
    listTileTheme: const ListTileThemeData(horizontalTitleGap: 0),
  );
}
