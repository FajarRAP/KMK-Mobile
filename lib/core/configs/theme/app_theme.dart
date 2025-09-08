import 'package:flutter/material.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    // primaryColor: AppColors.primaryPurple,
    colorSchemeSeed: AppColors.primaryPurple,
    scaffoldBackgroundColor: AppColors.lightBackground,
    appBarTheme: _appBarTheme,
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

  static const _appBarTheme = AppBarTheme(
    actionsPadding: EdgeInsets.only(right: 10),
    centerTitle: true,
    titleTextStyle: TextStyle(
      fontFamily: 'Plus Jakarta Sans',
      fontWeight: FontWeight.w800,
      letterSpacing: -0.02,
    ),
  );
}
