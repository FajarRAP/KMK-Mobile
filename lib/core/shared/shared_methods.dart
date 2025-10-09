import 'dart:io';

import 'package:another_flushbar/flushbar.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

import '../../features/dashboard/domain/entities/summary_entity.dart';
import '../configs/assets/app_vectors.dart';
import '../configs/theme/app_colors.dart';
import '../configs/theme/app_theme.dart';
import '../exceptions/exceptions.dart';

Future<void> showCustomSnackbar(BuildContext context, String message) async {
  await Flushbar(
    margin: const EdgeInsets.all(8),
    borderRadius: BorderRadius.circular(8),
    flushbarPosition: FlushbarPosition.TOP,
    icon: SvgPicture.asset(AppVectors.alertIcon),
    padding: EdgeInsets.fromLTRB(16.w, 14.h, 10.w, 14.h),
    backgroundColor: AppColors.notifErrorColor,
    dismissDirection: FlushbarDismissDirection.HORIZONTAL,
    messageText: Text(
      message,
      style: TextStyle(
        color: AppColors.neutral100KMKColor,
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.03,
      ),
    ),
    duration: const Duration(seconds: 2),
  ).show(context);
}

Flushbar dangerFlushbar(String message) {
  return Flushbar(
    margin: const EdgeInsets.all(8),
    borderRadius: BorderRadius.circular(8),
    flushbarPosition: FlushbarPosition.TOP,
    icon: SvgPicture.asset(AppVectors.alertIcon),
    padding: EdgeInsets.fromLTRB(16.w, 14.h, 10.w, 14.h),
    backgroundColor: AppColors.notifErrorColor,
    dismissDirection: FlushbarDismissDirection.HORIZONTAL,
    messageText: Text(
      message,
      style: TextStyle(
        color: AppColors.neutral100KMKColor,
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.03,
      ),
    ),
    duration: const Duration(seconds: 2),
  );
}

Flushbar successFlushbar(String message) {
  return Flushbar(
    margin: const EdgeInsets.all(8),
    borderRadius: BorderRadius.circular(8),
    flushbarPosition: FlushbarPosition.TOP,
    icon: SvgPicture.asset(AppVectors.alertIcon),
    padding: EdgeInsets.fromLTRB(16.w, 14.h, 10.w, 14.h),
    backgroundColor: AppColors.greenKMK,
    dismissDirection: FlushbarDismissDirection.HORIZONTAL,
    messageText: Text(
      message,
      style: TextStyle(
        color: AppColors.neutral100KMKColor,
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.03,
      ),
    ),
    duration: const Duration(seconds: 2),
  );
}

Exception handleDioException(DioException de) {
  final data = de.response?.data;
  final isMap = data is Map<String, dynamic>;

  if (de.error is NotFoundException) {
    return NotFoundException(
      message: isMap ? data['message'] : null,
      statusCode: de.response?.statusCode,
    );
  }

  if (de.error is SocketException) {
    return const SocketException(
        'No internet connection found. Data may be outdated.');
  }

  return ServerException(
    message: isMap ? data['message'] : null,
    statusCode: de.response?.statusCode,
  );
}

extension DateTimeFormatting on DateTime {
  String get toYmdFormat => DateFormat('yyyy-MM-dd').format(this);
}

extension StringExtensions on String {
  double get removePercentToDouble {
    if (this == '...' || isEmpty) return 0.0;

    return double.tryParse(replaceAll('%', '')) ?? 0;

    final cleanedString =
        replaceAll('%', '').replaceAll('.', '').replaceAll(',', '.');

    return double.tryParse(cleanedString) ?? 0.0;
  }

  /// Current is using comma (,) as thousand separator
  String get toThousandSeparator {
    return NumberFormat('#,##0.###', 'en_US')
        .format(double.tryParse(replaceAll(',', '.')) ?? 0);
    if (isEmpty) return '0';

    final cleanedString = replaceAll(RegExp(r'[^0-9,.]'), '');

    var parsableString = '';
    if (cleanedString.contains(',') && cleanedString.contains('.')) {
      if (cleanedString.lastIndexOf(',') > cleanedString.lastIndexOf('.')) {
        parsableString = cleanedString.replaceAll('.', '').replaceAll(',', '.');
      } else {
        parsableString = cleanedString.replaceAll(',', '');
      }
    } else {
      parsableString = cleanedString.replaceAll(',', '.');
    }

    final value = double.tryParse(parsableString) ?? 0.0;

    return NumberFormat('#,##0.###', 'en_US').format(value);
  }

  String get toTitleCase => toLowerCase().split(' ').map((word) {
        if (word.isEmpty) return word;
        return word[0].toUpperCase() + word.substring(1);
      }).join(' ');

  double get toDouble => double.tryParse(this) ?? 0.0;
}

extension ThemeContext on BuildContext {
  AppColorExtension get colors =>
      Theme.of(this).extension<AppColorExtension>()!;
}

bool isOverBudget(SummaryEntity? summary) =>
    (summary?.result.toDouble ?? 0.0) > (summary?.target.toDouble ?? 0.0);
