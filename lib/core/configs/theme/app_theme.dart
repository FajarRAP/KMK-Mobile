import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
  static const _lightColors = AppColorsLight();
  static const _darkColors = AppColorsDark();

  static final lightTheme = ThemeData(
    appBarTheme: _appBarTheme(
      color: _lightColors.headerColor,
      fontColor: _lightColors.appBarTitleColor,
    ),
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _lightColors.primaryPurple,
      primary: _lightColors.primaryPurple,
      brightness: Brightness.light,
    ),
    fontFamily: 'Inter',
    listTileTheme: const ListTileThemeData(horizontalTitleGap: 0),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: _lightColors.primaryPurple,
    ),
    scaffoldBackgroundColor: _lightColors.bodyColor,
    extensions: <ThemeExtension<dynamic>>[
      AppColorExtension.fromInterface(_lightColors),
    ],
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {TargetPlatform.android: CupertinoPageTransitionsBuilder()},
    ),
  );

  static final darkTheme = ThemeData(
    appBarTheme: _appBarTheme(
      color: _darkColors.headerColor,
      fontColor: _darkColors.appBarTitleColor,
    ),
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _darkColors.primaryPurple,
      primary: _darkColors.primaryPurple,
      brightness: Brightness.dark,
    ),
    fontFamily: 'Inter',
    listTileTheme: const ListTileThemeData(horizontalTitleGap: 0),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: _darkColors.primaryPurple,
    ),
    scaffoldBackgroundColor: _darkColors.bodyColor,
    extensions: <ThemeExtension<dynamic>>[
      AppColorExtension.fromInterface(_darkColors),
    ],
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {TargetPlatform.android: CupertinoPageTransitionsBuilder()},
    ),
  );

  static AppBarTheme _appBarTheme({
    required Color color,
    required Color fontColor,
  }) {
    return AppBarTheme(
      actionsPadding: const EdgeInsets.only(right: 10),
      centerTitle: true,
      backgroundColor: color,
      titleTextStyle: TextStyle(
        color: fontColor,
        fontFamily: 'Plus Jakarta Sans',
        fontSize: 20,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.02,
      ),
    );
  }
}

class AppColorExtension extends ThemeExtension<AppColorExtension> {
  const AppColorExtension({
    required this.primaryBlue,
    required this.primaryPurple,
    required this.primaryIdeasBlue,
    required this.lightBackground,
    required this.darkBackground,
    required this.loginBackground,
    required this.shadowColor,
    required this.enabledColor,
    required this.focusedColor,
    required this.disabledColor,
    required this.enabledCheckboxColor,
    required this.blackColor,
    required this.activeTrackColor,
    required this.activeThumbColor,
    required this.inActiveTrackColor,
    required this.inActiveThumbColor,
    required this.badgeColor,
    required this.softGreyColor,
    required this.hintTextColor,
    required this.indicatorTabtColor,
    required this.softGreenColor,
    required this.darkGreenColor,
    required this.linearProgressBgColor,
    required this.borderColor,
    required this.greenBgCardColor,
    required this.greenKMK,
    required this.redKMK,
    required this.greyKMK,
    required this.yellowKMK,
    required this.blackKMK,
    required this.whiteGradientColor,
    required this.blackShadowColor,
    required this.greyShadow1Color,
    required this.greyShadow2Color,
    required this.greyShadow3Color,
    required this.greyD0D0DB,
    required this.greyF2F5F6,
    required this.redShadowColor,
    required this.greyBorderColor,
    required this.datePickerBackgroundColor,
    required this.cellBgColor,
    required this.completeStatusColor,
    required this.inProgressStatusColor,
    required this.neutralKMKColor,
    required this.neutral100KMKColor,
    required this.neutral700KMKColor,
    required this.primaryFutureBlueColor,
    required this.hoursTextColor,
    required this.outlinedNotifColor,
    required this.notifBgColor,
    required this.notifErrorColor,
    required this.softRedColor,
    required this.darkRedColor,
    required this.cardColor,
    required this.backgroundColor,
    required this.headerColor,
    required this.titleColor,
    required this.tabBgColor,
    required this.calendarIconColor,
    required this.headerTitleColor,
    required this.navbarIconColor,
    required this.navbarTitleColor,
    required this.dateBorderColor,
    required this.titleTextColor,
    required this.resultTextColor,
    required this.newNotifBgColor,
    required this.notifTextColor,
    required this.newNotifTitleColor,
    required this.notifTitleColor,
    required this.primaryDividerColor,
    required this.secondaryDividerColor,
    required this.tertiaryDividerColor,
    required this.obscuredColor,
    required this.unobscuredColor,
    required this.primaryBackgroundColor,
    required this.accessLockedColor,
    required this.cardSurface,
    required this.onSurfaceSoft,
    required this.onSurface,
    required this.bodyColor,
    required this.cardSurfaceSoft,
    required this.appBarTitleColor,
    required this.dateFilterBackgroundColor,
    required this.dateFilterForegroundColor,
    required this.dateFilterBorderColor,
    required this.buttonDisabledColor,
    required this.costBudgetIconColor,
  });

  factory AppColorExtension.fromInterface(AppColorsInterface colors) {
    return AppColorExtension(
      primaryBlue: colors.primaryBlue,
      primaryPurple: colors.primaryPurple,
      primaryIdeasBlue: colors.primaryIdeasBlue,
      lightBackground: colors.lightBackground,
      darkBackground: colors.darkBackground,
      loginBackground: colors.loginBackground,
      shadowColor: colors.shadowColor,
      enabledColor: colors.enabledColor,
      focusedColor: colors.focusedColor,
      disabledColor: colors.disabledColor,
      enabledCheckboxColor: colors.enabledCheckboxColor,
      blackColor: colors.blackColor,
      activeTrackColor: colors.activeTrackColor,
      activeThumbColor: colors.activeThumbColor,
      inActiveTrackColor: colors.inActiveTrackColor,
      inActiveThumbColor: colors.inActiveThumbColor,
      badgeColor: colors.badgeColor,
      softGreyColor: colors.softGreyColor,
      hintTextColor: colors.hintTextColor,
      indicatorTabtColor: colors.indicatorTabtColor,
      softGreenColor: colors.softGreenColor,
      darkGreenColor: colors.darkGreenColor,
      linearProgressBgColor: colors.linearProgressBgColor,
      borderColor: colors.borderColor,
      greenBgCardColor: colors.greenBgCardColor,
      greenKMK: colors.greenKMK,
      redKMK: colors.redKMK,
      greyKMK: colors.greyKMK,
      yellowKMK: colors.yellowKMK,
      blackKMK: colors.blackKMK,
      whiteGradientColor: colors.whiteGradientColor,
      blackShadowColor: colors.blackShadowColor,
      greyShadow1Color: colors.greyShadow1Color,
      greyShadow2Color: colors.greyShadow2Color,
      greyShadow3Color: colors.greyShadow3Color,
      greyD0D0DB: colors.greyD0D0DB,
      greyF2F5F6: colors.greyF2F5F6,
      redShadowColor: colors.redShadowColor,
      greyBorderColor: colors.greyBorderColor,
      datePickerBackgroundColor: colors.datePickerBackgroundColor,
      cellBgColor: colors.cellBgColor,
      completeStatusColor: colors.completeStatusColor,
      inProgressStatusColor: colors.inProgressStatusColor,
      neutralKMKColor: colors.neutralKMKColor,
      neutral100KMKColor: colors.neutral100KMKColor,
      neutral700KMKColor: colors.neutral700KMKColor,
      primaryFutureBlueColor: colors.primaryFutureBlueColor,
      hoursTextColor: colors.dateColor,
      outlinedNotifColor: colors.outlinedNotifColor,
      notifBgColor: colors.notifBgColor,
      notifErrorColor: colors.notifErrorColor,
      softRedColor: colors.softRedColor,
      darkRedColor: colors.darkRedColor,
      cardSurface: colors.cardSurface,
      onSurfaceSoft: colors.onSurfaceSoft,
      onSurface: colors.onSurface,
      bodyColor: colors.bodyColor,
      cardSurfaceSoft: colors.cardSurfaceSoft,
      titleColor: colors.titleColor,
      headerColor: colors.headerColor,
      appBarTitleColor: colors.appBarTitleColor,
      dateFilterBackgroundColor: colors.dateFilterBackgroundColor,
      dateFilterForegroundColor: colors.dateFilterForegroundColor,
      dateFilterBorderColor: colors.dateFilterBorderColor,
      cardColor: colors.cardColor,
      backgroundColor: colors.backgroundColor,
      tabBgColor: colors.tabBgColor,
      calendarIconColor: colors.calendarIconColor,
      headerTitleColor: colors.headerTitleColor,
      navbarIconColor: colors.navbarIconColor,
      navbarTitleColor: colors.navbarTitleColor,
      dateBorderColor: colors.dateBorderColor,
      titleTextColor: colors.titleTextColor,
      resultTextColor: colors.resultTextColor,
      newNotifBgColor: colors.newNotifBgColor,
      notifTextColor: colors.notifTextColor,
      newNotifTitleColor: colors.newNotifTitleColor,
      notifTitleColor: colors.notifTextColor,
      primaryDividerColor: colors.primaryDividerColor,
      secondaryDividerColor: colors.secondaryDividerColor,
      tertiaryDividerColor: colors.tertiaryDividerColor,
      obscuredColor: colors.obscuredColor,
      unobscuredColor: colors.unobscuredColor,
      primaryBackgroundColor: colors.primaryBackgroundColor,
      accessLockedColor: colors.accessLockedColor,
      buttonDisabledColor: colors.buttonDisabledColor,
      costBudgetIconColor: colors.costBudgetIconColor,
    );
  }

  final Color primaryBlue;
  final Color primaryPurple;
  final Color primaryIdeasBlue;
  final Color lightBackground;
  final Color darkBackground;
  final Color loginBackground;
  final Color shadowColor;
  final Color enabledColor;
  final Color focusedColor;
  final Color disabledColor;
  final Color enabledCheckboxColor;
  final Color blackColor;
  final Color activeTrackColor;
  final Color activeThumbColor;
  final Color inActiveTrackColor;
  final Color inActiveThumbColor;
  final Color badgeColor;
  final Color softGreyColor;
  final Color hintTextColor;
  final Color indicatorTabtColor;
  final Color softGreenColor;
  final Color darkGreenColor;
  final Color linearProgressBgColor;
  final Color borderColor;
  final Color greenBgCardColor;
  final Color greenKMK;
  final Color redKMK;
  final Color greyKMK;
  final Color yellowKMK;
  final Color blackKMK;
  final Color whiteGradientColor;
  final Color blackShadowColor;
  final Color greyShadow1Color;
  final Color greyShadow2Color;
  final Color greyShadow3Color;
  final Color greyD0D0DB;
  final Color greyF2F5F6;
  final Color redShadowColor;
  final Color greyBorderColor;
  final Color datePickerBackgroundColor;
  final Color cellBgColor;
  final Color completeStatusColor;
  final Color inProgressStatusColor;
  final Color neutralKMKColor;
  final Color neutral100KMKColor;
  final Color neutral700KMKColor;
  final Color primaryFutureBlueColor;
  final Color hoursTextColor;
  final Color outlinedNotifColor;
  final Color notifBgColor;
  final Color notifErrorColor;
  final Color softRedColor;
  final Color darkRedColor;
  final Color cardColor;
  final Color backgroundColor;
  final Color headerColor;
  final Color titleColor;
  final Color tabBgColor;
  final Color calendarIconColor;
  final Color headerTitleColor;
  final Color navbarIconColor;
  final Color navbarTitleColor;
  final Color dateBorderColor;
  final Color titleTextColor;
  final Color resultTextColor;
  final Color newNotifBgColor;
  final Color notifTextColor;
  final Color newNotifTitleColor;
  final Color notifTitleColor;
  final Color primaryDividerColor;
  final Color secondaryDividerColor;
  final Color tertiaryDividerColor;
  final Color obscuredColor;
  final Color unobscuredColor;
  final Color primaryBackgroundColor;
  final Color accessLockedColor;
  final Color cardSurface;
  final Color cardSurfaceSoft;
  final Color onSurfaceSoft;
  final Color onSurface;
  final Color bodyColor;
  final Color appBarTitleColor;
  final Color dateFilterBackgroundColor;
  final Color dateFilterForegroundColor;
  final Color dateFilterBorderColor;
  final Color buttonDisabledColor;
  final Color costBudgetIconColor;

  @override
  ThemeExtension<AppColorExtension> copyWith({
    Color? primaryBlue,
    Color? primaryPurple,
    Color? primaryIdeasBlue,
    Color? lightBackground,
    Color? darkBackground,
    Color? loginBackground,
    Color? shadowColor,
    Color? enabledColor,
    Color? focusedColor,
    Color? disabledColor,
    Color? enabledCheckboxColor,
    Color? blackColor,
    Color? activeTrackColor,
    Color? activeThumbColor,
    Color? inActiveTrackColor,
    Color? inActiveThumbColor,
    Color? badgeColor,
    Color? softGreyColor,
    Color? hintTextColor,
    Color? indicatorTabtColor,
    Color? softGreenColor,
    Color? darkGreenColor,
    Color? linearProgressBgColor,
    Color? borderColor,
    Color? greenBgCardColor,
    Color? greenKMK,
    Color? redKMK,
    Color? greyKMK,
    Color? yellowKMK,
    Color? blackKMK,
    Color? whiteGradientColor,
    Color? blackShadowColor,
    Color? greyShadow1Color,
    Color? greyShadow2Color,
    Color? greyShadow3Color,
    Color? greyD0D0DB,
    Color? greyF2F5F6,
    Color? redShadowColor,
    Color? greyBorderColor,
    Color? datePickerBackgroundColor,
    Color? cellBgColor,
    Color? completeStatusColor,
    Color? inProgressStatusColor,
    Color? neutralKMKColor,
    Color? neutral100KMKColor,
    Color? neutral700KMKColor,
    Color? primaryFutureBlueColor,
    Color? dateColor,
    Color? outlinedNotifColor,
    Color? notifBgColor,
    Color? notifErrorColor,
    Color? softRedColor,
    Color? darkRedColor,
    Color? cardColor,
    Color? backgroundColor,
    Color? headerColor,
    Color? titleColor,
    Color? tabBgColor,
    Color? calendarIconColor,
    Color? headerTitleColor,
    Color? navbarIconColor,
    Color? navbarTitleColor,
    Color? dateBorderColor,
    Color? titleTextColor,
    Color? resultTextColor,
    Color? newNotifBgColor,
    Color? notifTextColor,
    Color? newNotifTitleColor,
    Color? notifTitleColor,
    Color? primaryDividerColor,
    Color? secondaryDividerColor,
    Color? tertiaryDividerColor,
    Color? obscuredColor,
    Color? unobscuredColor,
    Color? primaryBackgroundColor,
    Color? accessLockedColor,
    Color? cardSurface,
    Color? onSurfaceSoft,
    Color? onSurface,
    Color? bodyColor,
    Color? cardSurfaceSoft,
    Color? appBarTitleColor,
    Color? dateFilterBackgroundColor,
    Color? dateFilterForegroundColor,
    Color? dateFilterBorderColor,
    Color? buttonDisabledColor,
    Color? costBudgetIconColor,
  }) {
    return AppColorExtension(
      primaryBlue: primaryBlue ?? this.primaryBlue,
      primaryPurple: primaryPurple ?? this.primaryPurple,
      primaryIdeasBlue: primaryIdeasBlue ?? this.primaryIdeasBlue,
      lightBackground: lightBackground ?? this.lightBackground,
      darkBackground: darkBackground ?? this.darkBackground,
      loginBackground: loginBackground ?? this.loginBackground,
      shadowColor: shadowColor ?? this.shadowColor,
      enabledColor: enabledColor ?? this.enabledColor,
      focusedColor: focusedColor ?? this.focusedColor,
      disabledColor: disabledColor ?? this.disabledColor,
      enabledCheckboxColor: enabledCheckboxColor ?? this.enabledCheckboxColor,
      blackColor: blackColor ?? this.blackColor,
      activeTrackColor: activeTrackColor ?? this.activeTrackColor,
      activeThumbColor: activeThumbColor ?? this.activeThumbColor,
      inActiveTrackColor: inActiveTrackColor ?? this.inActiveTrackColor,
      inActiveThumbColor: inActiveThumbColor ?? this.inActiveThumbColor,
      badgeColor: badgeColor ?? this.badgeColor,
      softGreyColor: softGreyColor ?? this.softGreyColor,
      hintTextColor: hintTextColor ?? this.hintTextColor,
      indicatorTabtColor: indicatorTabtColor ?? this.indicatorTabtColor,
      softGreenColor: softGreenColor ?? this.softGreenColor,
      darkGreenColor: darkGreenColor ?? this.darkGreenColor,
      linearProgressBgColor:
          linearProgressBgColor ?? this.linearProgressBgColor,
      borderColor: borderColor ?? this.borderColor,
      greenBgCardColor: greenBgCardColor ?? this.greenBgCardColor,
      greenKMK: greenKMK ?? this.greenKMK,
      redKMK: redKMK ?? this.redKMK,
      greyKMK: greyKMK ?? this.greyKMK,
      yellowKMK: yellowKMK ?? this.yellowKMK,
      blackKMK: blackKMK ?? this.blackKMK,
      whiteGradientColor: whiteGradientColor ?? this.whiteGradientColor,
      blackShadowColor: blackShadowColor ?? this.blackShadowColor,
      greyShadow1Color: greyShadow1Color ?? this.greyShadow1Color,
      greyShadow2Color: greyShadow2Color ?? this.greyShadow2Color,
      greyShadow3Color: greyShadow3Color ?? this.greyShadow3Color,
      greyD0D0DB: greyD0D0DB ?? this.greyD0D0DB,
      greyF2F5F6: greyF2F5F6 ?? this.greyF2F5F6,
      redShadowColor: redShadowColor ?? this.redShadowColor,
      greyBorderColor: greyBorderColor ?? this.greyBorderColor,
      datePickerBackgroundColor:
          datePickerBackgroundColor ?? this.datePickerBackgroundColor,
      cellBgColor: cellBgColor ?? this.cellBgColor,
      completeStatusColor: completeStatusColor ?? this.completeStatusColor,
      inProgressStatusColor:
          inProgressStatusColor ?? this.inProgressStatusColor,
      neutralKMKColor: neutralKMKColor ?? this.neutralKMKColor,
      neutral100KMKColor: neutral100KMKColor ?? this.neutral100KMKColor,
      neutral700KMKColor: neutral700KMKColor ?? this.neutral700KMKColor,
      primaryFutureBlueColor:
          primaryFutureBlueColor ?? this.primaryFutureBlueColor,
      hoursTextColor: dateColor ?? this.hoursTextColor,
      outlinedNotifColor: outlinedNotifColor ?? this.outlinedNotifColor,
      notifBgColor: notifBgColor ?? this.notifBgColor,
      notifErrorColor: notifErrorColor ?? this.notifErrorColor,
      softRedColor: softRedColor ?? this.softRedColor,
      darkRedColor: darkRedColor ?? this.darkRedColor,
      cardColor: cardColor ?? this.cardColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      headerColor: headerColor ?? this.headerColor,
      titleColor: titleColor ?? this.titleColor,
      tabBgColor: tabBgColor ?? this.tabBgColor,
      calendarIconColor: calendarIconColor ?? this.calendarIconColor,
      headerTitleColor: headerTitleColor ?? this.headerColor,
      navbarIconColor: navbarIconColor ?? this.navbarIconColor,
      navbarTitleColor: navbarTitleColor ?? this.navbarTitleColor,
      dateBorderColor: dateBorderColor ?? this.dateBorderColor,
      titleTextColor: titleTextColor ?? this.titleTextColor,
      resultTextColor: resultTextColor ?? this.resultTextColor,
      newNotifBgColor: newNotifBgColor ?? this.newNotifBgColor,
      notifTextColor: newNotifBgColor ?? this.notifTextColor,
      newNotifTitleColor: newNotifTitleColor ?? this.newNotifTitleColor,
      notifTitleColor: notifTitleColor ?? this.notifTitleColor,
      primaryDividerColor: primaryDividerColor ?? this.primaryDividerColor,
      secondaryDividerColor:
          secondaryDividerColor ?? this.secondaryDividerColor,
      tertiaryDividerColor: tertiaryDividerColor ?? this.tertiaryDividerColor,
      obscuredColor: obscuredColor ?? this.obscuredColor,
      unobscuredColor: unobscuredColor ?? this.unobscuredColor,
      primaryBackgroundColor:
          primaryBackgroundColor ?? this.primaryBackgroundColor,
      accessLockedColor: accessLockedColor ?? this.accessLockedColor,
      cardSurface: cardSurface ?? this.cardSurface,
      onSurfaceSoft: onSurfaceSoft ?? this.onSurfaceSoft,
      onSurface: onSurface ?? this.onSurface,
      bodyColor: bodyColor ?? this.bodyColor,
      cardSurfaceSoft: cardSurfaceSoft ?? this.cardSurfaceSoft,
      appBarTitleColor: appBarTitleColor ?? this.appBarTitleColor,
      dateFilterBackgroundColor:
          dateFilterBackgroundColor ?? this.dateFilterBackgroundColor,
      dateFilterForegroundColor:
          dateFilterForegroundColor ?? this.dateFilterForegroundColor,
      dateFilterBorderColor:
          dateFilterBorderColor ?? this.dateFilterBorderColor,
      buttonDisabledColor: cardSurfaceSoft ?? this.buttonDisabledColor,
      costBudgetIconColor: costBudgetIconColor ?? this.costBudgetIconColor,
    );
  }

  @override
  ThemeExtension<AppColorExtension> lerp(
    covariant ThemeExtension<AppColorExtension>? other,
    double t,
  ) {
    if (other is! AppColorExtension) {
      return this;
    }

    return AppColorExtension(
      primaryBlue: Color.lerp(primaryBlue, other.primaryBlue, t)!,
      primaryPurple: Color.lerp(primaryPurple, other.primaryPurple, t)!,
      primaryIdeasBlue: Color.lerp(
        primaryIdeasBlue,
        other.primaryIdeasBlue,
        t,
      )!,
      lightBackground: Color.lerp(lightBackground, other.lightBackground, t)!,
      darkBackground: Color.lerp(darkBackground, other.darkBackground, t)!,
      loginBackground: Color.lerp(loginBackground, other.loginBackground, t)!,
      shadowColor: Color.lerp(shadowColor, other.shadowColor, t)!,
      enabledColor: Color.lerp(enabledColor, other.enabledColor, t)!,
      focusedColor: Color.lerp(focusedColor, other.focusedColor, t)!,
      disabledColor: Color.lerp(disabledColor, other.disabledColor, t)!,
      enabledCheckboxColor: Color.lerp(
        enabledCheckboxColor,
        other.enabledCheckboxColor,
        t,
      )!,
      blackColor: Color.lerp(blackColor, other.blackColor, t)!,
      activeTrackColor: Color.lerp(
        activeTrackColor,
        other.activeTrackColor,
        t,
      )!,
      activeThumbColor: Color.lerp(
        activeThumbColor,
        other.activeThumbColor,
        t,
      )!,
      inActiveTrackColor: Color.lerp(
        inActiveTrackColor,
        other.inActiveTrackColor,
        t,
      )!,
      inActiveThumbColor: Color.lerp(
        inActiveThumbColor,
        other.inActiveThumbColor,
        t,
      )!,
      badgeColor: Color.lerp(badgeColor, other.badgeColor, t)!,
      softGreyColor: Color.lerp(softGreyColor, other.softGreyColor, t)!,
      hintTextColor: Color.lerp(hintTextColor, other.hintTextColor, t)!,
      indicatorTabtColor: Color.lerp(
        indicatorTabtColor,
        other.indicatorTabtColor,
        t,
      )!,
      softGreenColor: Color.lerp(softGreenColor, other.softGreenColor, t)!,
      darkGreenColor: Color.lerp(darkGreenColor, other.darkGreenColor, t)!,
      linearProgressBgColor: Color.lerp(
        linearProgressBgColor,
        other.linearProgressBgColor,
        t,
      )!,
      borderColor: Color.lerp(borderColor, other.borderColor, t)!,
      greenBgCardColor: Color.lerp(
        greenBgCardColor,
        other.greenBgCardColor,
        t,
      )!,
      greenKMK: Color.lerp(greenKMK, other.greenKMK, t)!,
      redKMK: Color.lerp(redKMK, other.redKMK, t)!,
      greyKMK: Color.lerp(greyKMK, other.greyKMK, t)!,
      yellowKMK: Color.lerp(yellowKMK, other.yellowKMK, t)!,
      blackKMK: Color.lerp(blackKMK, other.blackKMK, t)!,
      whiteGradientColor: Color.lerp(
        whiteGradientColor,
        other.whiteGradientColor,
        t,
      )!,
      blackShadowColor: Color.lerp(
        blackShadowColor,
        other.blackShadowColor,
        t,
      )!,
      greyShadow1Color: Color.lerp(
        greyShadow1Color,
        other.greyShadow1Color,
        t,
      )!,
      greyShadow2Color: Color.lerp(
        greyShadow2Color,
        other.greyShadow2Color,
        t,
      )!,
      greyShadow3Color: Color.lerp(
        greyShadow3Color,
        other.greyShadow3Color,
        t,
      )!,
      greyD0D0DB: Color.lerp(greyD0D0DB, other.greyD0D0DB, t)!,
      greyF2F5F6: Color.lerp(greyF2F5F6, other.greyF2F5F6, t)!,
      redShadowColor: Color.lerp(redShadowColor, other.redShadowColor, t)!,
      greyBorderColor: Color.lerp(greyBorderColor, other.greyBorderColor, t)!,
      datePickerBackgroundColor: Color.lerp(
        datePickerBackgroundColor,
        other.datePickerBackgroundColor,
        t,
      )!,
      cellBgColor: Color.lerp(cellBgColor, other.cellBgColor, t)!,
      completeStatusColor: Color.lerp(
        completeStatusColor,
        other.completeStatusColor,
        t,
      )!,
      inProgressStatusColor: Color.lerp(
        inProgressStatusColor,
        other.inProgressStatusColor,
        t,
      )!,
      neutralKMKColor: Color.lerp(neutralKMKColor, other.neutralKMKColor, t)!,
      neutral100KMKColor: Color.lerp(
        neutral100KMKColor,
        other.neutral100KMKColor,
        t,
      )!,
      neutral700KMKColor: Color.lerp(
        neutral700KMKColor,
        other.neutral700KMKColor,
        t,
      )!,
      primaryFutureBlueColor: Color.lerp(
        primaryFutureBlueColor,
        other.primaryFutureBlueColor,
        t,
      )!,
      hoursTextColor: Color.lerp(hoursTextColor, other.hoursTextColor, t)!,
      outlinedNotifColor: Color.lerp(
        outlinedNotifColor,
        other.outlinedNotifColor,
        t,
      )!,
      notifBgColor: Color.lerp(notifBgColor, other.notifBgColor, t)!,
      notifErrorColor: Color.lerp(notifErrorColor, other.notifErrorColor, t)!,
      softRedColor: Color.lerp(softRedColor, other.softRedColor, t)!,
      darkRedColor: Color.lerp(darkRedColor, other.darkRedColor, t)!,
      cardColor: Color.lerp(cardColor, other.cardColor, t)!,
      backgroundColor: Color.lerp(backgroundColor, other.backgroundColor, t)!,
      headerColor: Color.lerp(headerColor, other.headerColor, t)!,
      tabBgColor: Color.lerp(tabBgColor, other.tabBgColor, t)!,
      titleColor: Color.lerp(titleColor, other.titleColor, t)!,
      calendarIconColor: Color.lerp(
        calendarIconColor,
        other.calendarIconColor,
        t,
      )!,
      headerTitleColor: Color.lerp(
        headerTitleColor,
        other.headerTitleColor,
        t,
      )!,
      navbarIconColor: Color.lerp(navbarIconColor, other.navbarIconColor, t)!,
      navbarTitleColor: Color.lerp(
        navbarTitleColor,
        other.navbarTitleColor,
        t,
      )!,
      dateBorderColor: Color.lerp(dateBorderColor, other.dateBorderColor, t)!,
      titleTextColor: Color.lerp(titleTextColor, other.titleTextColor, t)!,
      resultTextColor: Color.lerp(resultTextColor, other.resultTextColor, t)!,
      newNotifBgColor: Color.lerp(newNotifBgColor, other.newNotifBgColor, t)!,
      notifTextColor: Color.lerp(notifTextColor, other.notifTextColor, t)!,
      newNotifTitleColor: Color.lerp(
        newNotifTitleColor,
        other.newNotifTitleColor,
        t,
      )!,
      notifTitleColor: Color.lerp(notifTitleColor, other.notifTitleColor, t)!,
      primaryDividerColor: Color.lerp(
        primaryDividerColor,
        other.primaryDividerColor,
        t,
      )!,
      secondaryDividerColor: Color.lerp(
        secondaryDividerColor,
        other.secondaryDividerColor,
        t,
      )!,
      tertiaryDividerColor: Color.lerp(
        tertiaryDividerColor,
        other.tertiaryDividerColor,
        t,
      )!,
      obscuredColor: Color.lerp(obscuredColor, other.obscuredColor, t)!,
      unobscuredColor: Color.lerp(unobscuredColor, other.unobscuredColor, t)!,
      primaryBackgroundColor: Color.lerp(
        primaryBackgroundColor,
        other.primaryBackgroundColor,
        t,
      )!,
      accessLockedColor: Color.lerp(
        accessLockedColor,
        other.accessLockedColor,
        t,
      )!,
      cardSurface: Color.lerp(cardSurface, other.cardSurface, t)!,
      onSurfaceSoft: Color.lerp(onSurfaceSoft, other.onSurfaceSoft, t)!,
      onSurface: Color.lerp(onSurface, other.onSurface, t)!,
      bodyColor: Color.lerp(bodyColor, other.bodyColor, t)!,
      cardSurfaceSoft: Color.lerp(cardSurfaceSoft, other.cardSurfaceSoft, t)!,
      appBarTitleColor: Color.lerp(
        appBarTitleColor,
        other.appBarTitleColor,
        t,
      )!,
      dateFilterBackgroundColor: Color.lerp(
        dateFilterBackgroundColor,
        other.dateFilterBackgroundColor,
        t,
      )!,
      dateFilterForegroundColor: Color.lerp(
        dateFilterForegroundColor,
        other.dateFilterForegroundColor,
        t,
      )!,
      dateFilterBorderColor: Color.lerp(
        dateFilterBorderColor,
        other.dateFilterBorderColor,
        t,
      )!,
      buttonDisabledColor: Color.lerp(
        buttonDisabledColor,
        other.buttonDisabledColor,
        t,
      )!,
      costBudgetIconColor: Color.lerp(
        costBudgetIconColor,
        other.costBudgetIconColor,
        t,
      )!,
    );
  }
}
