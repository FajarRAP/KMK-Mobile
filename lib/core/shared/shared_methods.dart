import 'package:another_flushbar/flushbar.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

import '../configs/assets/app_vectors.dart';
import '../configs/theme/app_colors.dart';
import '../domain/entities/threshold_entity.dart';
import '../enums/enums.dart';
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

  return ServerException(
    message: isMap ? data['message'] : null,
    statusCode: de.response?.statusCode,
  );
}

extension DateTimeFormatting on DateTime {
  String get toYmdFormat => DateFormat('yyyy-MM-dd').format(this);
}

extension StringExtensions on String {
  double get removePercentToDouble =>
      this == '...' ? 0.0 : double.tryParse(replaceAll('%', '')) ?? 0.0;

  /// Current is using comma (,) as thousand separator
  String get toThousandSeparator => NumberFormat('#,##0.###', 'en_US')
      .format(double.tryParse(replaceAll(',', '.')) ?? 0);

  String get toTitleCase => toLowerCase().split(' ').map((word) {
        if (word.isEmpty) return word;
        return word[0].toUpperCase() + word.substring(1);
      }).join(' ');

  double get toDouble => double.tryParse(this) ?? 0.0;
}

ThresholdColor determineThresholdColor(String rate, ThresholdEntity threshold) {
  final rateDouble = rate.removePercentToDouble;

  switch (threshold.thresholdType) {
    case 'Under':
      if (rateDouble == 0) {
        return ThresholdColor.grey;
      } else if (rateDouble >= threshold.max) {
        return ThresholdColor.red;
      } else if (rateDouble >= threshold.mid && rateDouble < threshold.max) {
        return ThresholdColor.yellow;
      } else if (rateDouble > threshold.min && rateDouble < threshold.mid) {
        return ThresholdColor.green;
      } else {
        return ThresholdColor.grey;
      }

    case 'Over':
      if (rateDouble == 0) {
        return ThresholdColor.grey;
      } else if (rateDouble >= threshold.max) {
        return ThresholdColor.green;
      } else if (rateDouble >= threshold.mid && rateDouble < threshold.max) {
        if (threshold.thresholdName == 'MI Score') {
          return ThresholdColor.red;
        }
        return ThresholdColor.yellow;
      } else if (rateDouble > threshold.min && rateDouble < threshold.mid) {
        if (threshold.thresholdName == 'MI Score') {
          return ThresholdColor.yellow;
        }
        return ThresholdColor.red;
      } else {
        return ThresholdColor.grey;
      }

    case 'Exact':
      return rateDouble != threshold.max
          ? ThresholdColor.red
          : ThresholdColor.green;

    default:
      return ThresholdColor.grey;
  }
}

Color determineChartColor(ThresholdColor thresholdColor) {
  return switch (thresholdColor) {
    ThresholdColor.green => AppColors.greenKMK,
    ThresholdColor.red => AppColors.redKMK,
    ThresholdColor.yellow => AppColors.yellowKMK,
    _ => AppColors.greyKMK,
  };
}
