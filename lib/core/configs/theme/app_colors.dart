import 'package:flutter/material.dart';

class AppColors {
  static const primaryBlue = Color(0xff00AED6);
  static const primaryPurple = Color(0xff224EF1);
  static const primaryIdeasBlue = Color(0xff224DF0);
  static const lightBackground = Color(0xffF2F5F6);
  static const darkBackground = Color(0xff1A1D21);
  static const loginBackground = Color(0xffFFFFFF);
  static const shadowColor = Color(0xff000000);
  static const enabledColor = Color(0xff888888);
  static const focusedColor = Color(0xff2548FA);
  static const disabledColor = Color(0xffAAAAAA);
  static const enabledCheckboxColor = Color(0xff202020);
  static const blackColor = Color(0xff202020);
  static const activeTrackColor = Color(0xffFFEDD3);
  static const activeThumbColor = Color(0xffED9C28);
  static const inActiveTrackColor = Color(0xffDBE3FF);
  static const inActiveThumbColor = Color(0xff061C70);
  static const badgeColor = Color(0xffF21821);
  static const softGreyColor = Color(0xff9292A3);
  static const hintTextColor = Color(0xffAAAAAA);
  static const indicatorTabtColor = Color(0xff4AACD2);
  static const softGreenColor = Color(0xffE9F3EB);
  static const darkGreenColor = Color(0xff47A447);
  static const linearProgressBgColor = Color(0xffD9D9D9);
  static const borderColor = Color(0xffDDDDDD);
  static const greenBgCardColor = Color(0xffEDF6ED);
  static const greenKMK = Color(0xff47A447);
  static const redKMK = Color(0xffD2322D);
  static const greyKMK = Color(0xff495057);
  static const yellowKMK = Color(0xffED9C28);
  static const blackKMK = Color(0xff202020);
  static const whiteGradientColor = Color(0xffF6F6F0);
  static const blackShadowColor = Color(0xff333333);
  static const greyShadow1Color = Color(0xffB3B3C0);
  static const greyShadow2Color = Color(0xff444444);
  static const greyShadow3Color = Color(0xffB3B3C0);
  static const greyD0D0DB = Color(0xffD0D0DB);
  static const greyF2F5F6 = Color(0xffF2F5F6);
  static const redShadowColor = Color(0xff9A5450);
  static const greyBorderColor = Color(0xffDDE1E4);
  static const datePickerBackgroundColor = Color(0xffF8F8F8);
  static const cellBgColor = Color(0xffF7F7F7);
  static const completeStatusColor = Color(0xffE5FFF3);
  static const inProgressStatusColor = Color(0xffFFEED7);
  static const neutralKMKColor = Color(0xff5E5E74);
  static const neutral100KMKColor = Color(0xffE8E8ED);
  static const neutral700KMKColor = Color(0xFF45455C);
  static const primaryFutureBlueColor = Color(0xff4AACD2);
  static const hoursTextColor = Color(0xff5D5D65);
  static const outlinedNotifColor = Color(0xffBBC0C0);
  static const notifBgColor = Color(0xffF5F7FF);
  static const notifErrorColor = Color(0xffD2322D);
  static const softRedColor = Color(0xffFEECEC);
  static const darkRedColor = Color(0xffD32F2F);
}

abstract interface class AppColorsInterface {
  Color get primaryBlue;
  Color get primaryPurple;
  Color get primaryIdeasBlue;
  Color get lightBackground;
  Color get darkBackground;
  Color get loginBackground;
  Color get shadowColor;
  Color get enabledColor;
  Color get focusedColor;
  Color get disabledColor;
  Color get enabledCheckboxColor;
  Color get blackColor;
  Color get activeTrackColor;
  Color get activeThumbColor;
  Color get inActiveTrackColor;
  Color get inActiveThumbColor;
  Color get badgeColor;
  Color get softGreyColor;
  Color get hintTextColor;
  Color get indicatorTabtColor;
  Color get softGreenColor;
  Color get darkGreenColor;
  Color get linearProgressBgColor;
  Color get greenBgCardColor;
  Color get greenKMK;
  Color get redKMK;
  Color get greyKMK;
  Color get yellowKMK;
  Color get blackKMK;
  Color get whiteGradientColor;
  Color get blackShadowColor;
  Color get greyShadow1Color;
  Color get greyShadow2Color;
  Color get greyShadow3Color;
  Color get greyD0D0DB;
  Color get greyF2F5F6;
  Color get redShadowColor;
  Color get greyBorderColor;
  Color get datePickerBackgroundColor;
  Color get cellBgColor;
  Color get completeStatusColor;
  Color get inProgressStatusColor;
  Color get neutralKMKColor;
  Color get neutral100KMKColor;
  Color get neutral700KMKColor;
  Color get primaryFutureBlueColor;
  Color get dateColor;
  Color get outlinedNotifColor;
  Color get notifBgColor;
  Color get notifErrorColor;
  Color get softRedColor;
  Color get darkRedColor;
  Color get cardColor;
  Color get backgroundColor;
  Color get headerColor;
  Color get titleColor;
  Color get notifTextColor;
  Color get tabBgColor;
  Color get calendarIconColor;
  Color get headerTitleColor;
  Color get navbarIconColor;
  Color get navbarTitleColor;
  Color get dateBorderColor;
  Color get titleTextColor;
  Color get resultTextColor;
  Color get newNotifBgColor;
  Color get newNotifTitleColor;
  Color get notifTitleColor;
  Color get primaryDividerColor;
  Color get secondaryDividerColor;
  Color get tertiaryDividerColor;
  Color get obscuredColor;
  Color get unobscuredColor;
  Color get primaryBackgroundColor;
  Color get accessLockedColor;
  Color get bodyColor;
  Color get borderColor;
  Color get cardSurface;
  Color get cardSurfaceSoft;
  Color get onSurfaceSoft;
  Color get onSurface;
  Color get appBarTitleColor;
  Color get dateFilterBackgroundColor;
  Color get dateFilterForegroundColor;
  Color get dateFilterBorderColor;
  Color get buttonDisabledColor;
  Color get costBudgetIconColor;
}

class AppColorsLight implements AppColorsInterface {
  const AppColorsLight();

  @override
  Color get primaryBlue => const Color(0xff00AED6);

  @override
  Color get primaryPurple => const Color(0xff224EF1);

  @override
  Color get primaryIdeasBlue => const Color(0xff224DF0);

  @override
  Color get lightBackground => const Color(0xffF2F5F6);

  @override
  Color get darkBackground => const Color(0xff1A1D21);

  @override
  Color get loginBackground => const Color(0xffFFFFFF);

  @override
  Color get shadowColor => const Color(0xff000000);

  @override
  Color get enabledColor => const Color(0xff888888);

  @override
  Color get focusedColor => const Color(0xff2548FA);

  @override
  Color get disabledColor => const Color(0xffAAAAAA);

  @override
  Color get enabledCheckboxColor => const Color(0xff202020);

  @override
  Color get blackColor => const Color(0xff202020);

  @override
  Color get activeTrackColor => const Color(0xffFFEDD3);

  @override
  Color get activeThumbColor => const Color(0xffED9C28);

  @override
  Color get inActiveTrackColor => const Color(0xffDBE3FF);

  @override
  Color get inActiveThumbColor => const Color(0xff061C70);

  @override
  Color get badgeColor => const Color(0xffF21821);

  @override
  Color get softGreyColor => const Color(0xff9292A3);

  @override
  Color get hintTextColor => const Color(0xffAAAAAA);

  @override
  Color get indicatorTabtColor => const Color(0xff4AACD2);

  @override
  Color get softGreenColor => const Color(0xffE9F3EB);

  @override
  Color get darkGreenColor => const Color(0xff47A447);

  @override
  Color get linearProgressBgColor => const Color(0xffD9D9D9);

  @override
  Color get borderColor => const Color(0xffDDDDDD);

  @override
  Color get greenBgCardColor => const Color(0xffEDF6ED);

  @override
  Color get greenKMK => const Color(0xff47A447);

  @override
  Color get redKMK => const Color(0xffD2322D);

  @override
  Color get greyKMK => const Color(0xff495057);

  @override
  Color get yellowKMK => const Color(0xFFED9C28);
  @override
  Color get blackKMK => const Color(0xff202020);

  @override
  Color get whiteGradientColor => const Color(0xffF6F6F0);

  @override
  Color get blackShadowColor => const Color(0xff333333);

  @override
  Color get greyShadow1Color => const Color(0xffB3B3C0);

  @override
  Color get greyShadow2Color => const Color(0xff444444);

  @override
  Color get greyShadow3Color => const Color(0xffB3B3C0);

  @override
  Color get greyD0D0DB => const Color(0xffD0D0DB);

  @override
  Color get greyF2F5F6 => const Color(0xffF2F5F6);

  @override
  Color get redShadowColor => const Color(0xff9A5450);

  @override
  Color get greyBorderColor => const Color(0xffDDE1E4);

  @override
  Color get datePickerBackgroundColor => const Color(0xffF8F8F8);

  @override
  Color get cellBgColor => const Color(0xffF7F7F7);

  @override
  Color get completeStatusColor => const Color(0xffE5FFF3);

  @override
  Color get inProgressStatusColor => const Color(0xffFFEED7);

  @override
  Color get neutralKMKColor => const Color(0xff5E5E74);

  @override
  Color get neutral100KMKColor => const Color(0xffE8E8ED);

  @override
  Color get neutral700KMKColor => const Color(0xFF45455C);

  @override
  Color get primaryFutureBlueColor => const Color(0xff4AACD2);

  @override
  Color get dateColor => const Color(0xff5D5D65);

  @override
  Color get outlinedNotifColor => const Color(0xffBBC0C0);

  @override
  Color get notifBgColor => const Color(0xffFFFFFF);

  @override
  Color get notifErrorColor => const Color(0xffD2322D);

  @override
  Color get softRedColor => const Color(0xffFEECEC);

  @override
  Color get darkRedColor => const Color(0xffD32F2F);

  @override
  Color get cardColor => const Color(0xffFFFFFF);

  @override
  Color get backgroundColor => const Color(0xffFFFFFF);

  @override
  Color get headerColor => const Color(0xff292E32);

  @override
  Color get titleColor => const Color(0xffFFFFFF);

  @override
  Color get notifTextColor => const Color(0xff202020);

  @override
  Color get tabBgColor => const Color(0xffFFFFFF);

  @override
  Color get calendarIconColor => const Color(0xff495057);

  @override
  Color get headerTitleColor => const Color(0xffFFFFFF);

  @override
  Color get navbarIconColor => const Color(0xff202020);

  @override
  Color get navbarTitleColor => const Color(0xff202020);

  @override
  Color get dateBorderColor => const Color(0xff9292A3);

  @override
  Color get titleTextColor => const Color(0xff9292A3);

  @override
  Color get resultTextColor => const Color(0xff414141);

  @override
  Color get newNotifBgColor => const Color(0xffF5F7FF);

  @override
  Color get newNotifTitleColor => const Color(0xFF224DF0);

  @override
  Color get notifTitleColor => const Color(0xff202020);

  @override
  Color get primaryDividerColor => const Color(0xffF4F4F0);

  @override
  Color get secondaryDividerColor => const Color(0xffAAAAAA);

  @override
  Color get tertiaryDividerColor => const Color(0xffFFFFFF);

  @override
  Color get obscuredColor => const Color(0xff202020);

  @override
  Color get unobscuredColor => const Color(0xff888888);

  @override
  Color get primaryBackgroundColor => const Color(0xffFFFFFF);

  @override
  Color get accessLockedColor => const Color(0xFF202020);

  @override
  Color get cardSurface => const Color(0xFFFFFFFF);

  @override
  Color get cardSurfaceSoft => const Color(0xFFFFFFFF);

  @override
  Color get onSurfaceSoft => const Color(0xFF9292A3);

  @override
  Color get onSurface => const Color(0xFF202020);

  @override
  Color get bodyColor => const Color(0xFFF2F5F6);

  @override
  Color get appBarTitleColor => const Color(0xFFFFFFFF);

  @override
  Color get dateFilterBackgroundColor => const Color(0xFFF8F8F8);

  @override
  Color get dateFilterBorderColor => const Color(0xFF9292A3);

  @override
  Color get dateFilterForegroundColor => const Color(0xFF495057);

  @override
  Color get buttonDisabledColor => const Color(0xffAAAAAA);

  @override
  Color get costBudgetIconColor => const Color(0xFF414141);
}

class AppColorsDark implements AppColorsInterface {
  const AppColorsDark();

  @override
  Color get primaryBlue => const Color(0xff00AED6);

  @override
  Color get primaryPurple => const Color(0xff224EF1);

  @override
  Color get primaryIdeasBlue => const Color(0xff5C7CFF);

  @override
  Color get lightBackground => const Color(0xff1A1D21);

  @override
  Color get darkBackground => const Color(0xff121212);

  @override
  Color get loginBackground => const Color(0xff1A1D21);

  @override
  Color get shadowColor => const Color(0xff000000);

  @override
  Color get enabledColor => const Color(0xffE0E0E0);

  @override
  Color get focusedColor => const Color(0xff4AACD2);

  @override
  Color get disabledColor => const Color(0xff616161);

  @override
  Color get enabledCheckboxColor => const Color(0xffFFFFFF);

  @override
  Color get blackColor => const Color(0xffFFFFFF);

  @override
  Color get activeTrackColor => const Color(0xff4A3A22);

  @override
  Color get activeThumbColor => const Color(0xffED9C28);

  @override
  Color get inActiveTrackColor => const Color(0xff2A3A6E);

  @override
  Color get inActiveThumbColor => const Color(0xffDBE3FF);

  @override
  Color get badgeColor => const Color(0xffF21821);

  @override
  Color get softGreyColor => const Color(0xffBDBDBD);

  @override
  Color get hintTextColor => const Color(0xffCED4DA);

  @override
  Color get indicatorTabtColor => const Color(0xff4AACD2);

  @override
  Color get softGreenColor => const Color(0xff2C3A35);

  @override
  Color get darkGreenColor => const Color(0xff66BB6A);

  @override
  Color get linearProgressBgColor => const Color(0xff313437);

  @override
  Color get borderColor => const Color(0xff45455C);

  @override
  Color get greenBgCardColor => const Color(0xff2C4A2D);

  @override
  // Color get greenKMK => const Color(0xFF60A154);
  Color get greenKMK => const Color(0xFF47A447);

  @override
  // Color get redKMK => const Color(0xFFC13F32);
  Color get redKMK => const Color(0xFFD2322D);

  @override
  Color get greyKMK => const Color(0xFF313437);

  @override
  Color get yellowKMK => const Color(0xFFE29F43);

  @override
  Color get blackKMK => const Color(0xffCED4DA);

  @override
  Color get whiteGradientColor => const Color(0xff121212);

  @override
  Color get blackShadowColor => const Color(0xff000000);

  @override
  Color get greyShadow1Color => const Color(0xff424242);

  @override
  Color get greyShadow2Color => const Color(0xff757575);

  @override
  Color get greyShadow3Color => const Color(0xff424242);

  @override
  Color get greyD0D0DB => const Color(0xff616161);

  @override
  Color get greyF2F5F6 => const Color(0xff212121);

  @override
  Color get redShadowColor => const Color(0xff5E3230);

  @override
  Color get greyBorderColor => const Color(0xff45455C);

  @override
  Color get datePickerBackgroundColor => const Color(0xff45455C);

  @override
  Color get cellBgColor => const Color(0xff212529);

  @override
  Color get completeStatusColor => const Color(0xff1E4633);

  @override
  Color get inProgressStatusColor => const Color(0xff4A3A22);

  @override
  Color get neutralKMKColor => const Color(0xff9292A3);

  @override
  Color get neutral100KMKColor => const Color(0xff282B2E);

  @override
  Color get neutral700KMKColor => const Color(0xffF5F5F5);

  @override
  Color get primaryFutureBlueColor => const Color(0xff4AACD2);

  @override
  Color get dateColor => const Color(0xffBDBDBD);

  @override
  Color get outlinedNotifColor => const Color(0xff5E5E74);

  @override
  Color get notifBgColor => const Color(0xff45455C);

  @override
  Color get notifErrorColor => const Color(0xffEF5350);

  @override
  Color get softRedColor => const Color(0xff413034);

  @override
  Color get darkRedColor => const Color(0xffE57373);

  @override
  Color get cardColor => const Color(0xff212529);

  @override
  Color get backgroundColor => const Color(0xff1A1D21);

  @override
  Color get headerColor => const Color(0xff292E32);

  @override
  Color get titleColor => const Color(0xff212529);

  @override
  Color get notifTextColor => const Color(0xffFFFFFF);

  @override
  Color get tabBgColor => const Color(0xff2C2C45);

  @override
  Color get calendarIconColor => const Color(0xffF2F5F6);

  @override
  Color get headerTitleColor => const Color(0xff4AACD2);

  @override
  Color get navbarIconColor => const Color(0xff9292A3);

  @override
  Color get navbarTitleColor => const Color(0xff9292A3);

  @override
  Color get dateBorderColor => const Color(0xff5E5E74);

  @override
  Color get titleTextColor => const Color(0xffCECECE);

  @override
  Color get resultTextColor => const Color(0xffCED4DA);

  @override
  Color get newNotifBgColor => const Color(0xff45455C);

  @override
  Color get newNotifTitleColor => const Color(0xff4AACD2);

  @override
  Color get notifTitleColor => const Color(0xffFFFFFF);

  @override
  Color get primaryDividerColor => const Color(0xff2C2E34);

  @override
  Color get secondaryDividerColor => const Color(0xff494D5A);

  @override
  Color get tertiaryDividerColor => const Color(0xff2C2E34);

  @override
  Color get obscuredColor => const Color(0xffFFFFFF);

  @override
  Color get unobscuredColor => const Color(0xff888888);

  @override
  Color get primaryBackgroundColor => const Color(0xff1A1D21);

  @override
  Color get accessLockedColor => const Color(0xFFFFFFFF);

  @override
  Color get cardSurface => const Color(0xFF212529);

  @override
  Color get cardSurfaceSoft => const Color(0xFF212529);

  @override
  Color get onSurfaceSoft => const Color(0xFFBDBDBD);

  @override
  Color get onSurface => const Color(0xFFCED4DA);

  @override
  Color get bodyColor => const Color(0xFF1A1D21);

  @override
  Color get appBarTitleColor => const Color(0xFF4AACD2);

  @override
  Color get dateFilterBackgroundColor => const Color(0xFF45455C);

  @override
  Color get dateFilterBorderColor => const Color(0xFF5E5E74);

  @override
  Color get dateFilterForegroundColor => const Color(0xFFF2F5F6);

  @override
  Color get buttonDisabledColor => const Color(0xff9292A3);

  @override
  Color get costBudgetIconColor => const Color(0xFFFFFFFF);
}
