import 'dart:io';

import 'package:another_flushbar/flushbar.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

import '../../features/dashboard/domain/entities/summary_entity.dart';
import '../configs/assets/app_vectors.dart';
import '../configs/constants/constants.dart';
import '../configs/theme/app_colors.dart';
import '../configs/theme/app_theme.dart';
import '../domain/entities/target_entity.dart';
import '../domain/entities/threshold_entity.dart';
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
    return const NotFoundException();
  }

  if (de.error is SocketException) {
    return const SocketException(
      'No internet connection found. Data may be outdated.',
    );
  }

  return ServerException(
    message: isMap ? data['message'] : null,
    statusCode: de.response?.statusCode,
  );
}

extension DateTimeFormatting on DateTime {
  String get toYmdFormat => DateFormat('yyyy-MM-dd').format(this);
  String get toMMMddyyyyFormat => DateFormat('MMM dd, yyyy').format(this);
}

extension StringExtensions on String {
  double get removePercentToDouble {
    if (this == '...' || isEmpty) return 0.0;

    return double.tryParse(replaceAll('%', '')) ?? 0;
  }

  /// Current is using comma (,) as thousand separator
  String get toThousandSeparator {
    return NumberFormat(
      '#,##0.###',
      'en_US',
    ).format(double.tryParse(replaceAll(',', '.')) ?? 0);
  }

  String get toTitleCase => toLowerCase()
      .split(' ')
      .map((word) {
        if (word.isEmpty) return word;
        return word[0].toUpperCase() + word.substring(1);
      })
      .join(' ');

  String get toTrainCase {
    final words = replaceAll('-', ' ').toLowerCase().split(' ');
    return words
        .map((word) {
          if (word.isEmpty) return word;
          return word[0].toUpperCase() + word.substring(1);
        })
        .join('-');
  }

  double get toDouble => double.tryParse(this) ?? 0.0;
}

extension ThemeContext on BuildContext {
  AppColorExtension get colors =>
      Theme.of(this).extension<AppColorExtension>()!;

  BoxDecoration get cardDecoration => BoxDecoration(
    color: colors.cardColor,
    border: Border.all(color: colors.borderColor, width: .7),
    borderRadius: BorderRadius.circular(10),
    boxShadow: BoxShadows.cardBoxShadow,
  );

  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
}

extension ListThresholdEntityExtension on List<ThresholdEntity> {
  ThresholdEntity getByName(String name) => firstWhere(
    (threshold) => threshold.loweredName == name.toLowerCase(),
    orElse: ThresholdEntity.empty,
  );
  ThresholdEntity getByCategory(String category) => firstWhere(
    (threshold) => threshold.loweredCategory == category.toLowerCase(),
    orElse: ThresholdEntity.empty,
  );
  ThresholdEntity getByCategoryAndName(String category, String name) =>
      firstWhere(
        (threshold) =>
            threshold.loweredCategory == category.toLowerCase() &&
            threshold.loweredName == name.toLowerCase(),
        orElse: ThresholdEntity.empty,
      );
}

extension ListTargetEntityExtension on List<TargetEntity> {
  TargetEntity getByName(String name) => firstWhere(
    (threshold) => threshold.loweredName == name.toLowerCase(),
    orElse: TargetEntity.empty,
  );
}

extension NumExtension on num {
  String get toFormattedString => NumberFormat('#,###').format(this);
}

bool isOverBudget(SummaryEntity? summary) =>
    (summary?.result.toDouble ?? 0.0) > (summary?.target.toDouble ?? 0.0);
