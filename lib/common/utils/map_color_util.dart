import 'dart:developer';

import 'package:flutter/material.dart';

import '../../core/configs/theme/app_colors.dart';
import '../../core/domain/entities/threshold_entity.dart';
import '../../core/shared/shared_methods.dart';

class MapColorUtil {
  /// Returns a color based on the given [value] and [threshold].
  static Color mapColor(String value, ThresholdEntity threshold) {
    final parsedRate = value.removePercentToDouble;
    log('parsedRate: $parsedRate');

    switch (threshold.thresholdType) {
      case 'Under':
        if (parsedRate == 0.0) {
          return AppColors.greyKMK;
        } else if (parsedRate >= threshold.max) {
          return AppColors.redKMK;
        } else if (parsedRate >= threshold.mid && parsedRate < threshold.max) {
          return AppColors.yellowKMK;
        } else if (parsedRate > threshold.min && parsedRate < threshold.mid) {
          return AppColors.greenKMK;
        } else {
          return AppColors.greyKMK;
        }
      case 'Over':
        if (parsedRate == 0.0) {
          return AppColors.greyKMK;
        } else if (parsedRate >= threshold.max) {
          return AppColors.greenKMK;
        } else if (parsedRate >= threshold.mid && parsedRate < threshold.max) {
          return threshold.thresholdName == 'MI Score'
              ? AppColors.redKMK
              : AppColors.yellowKMK;
        } else if (parsedRate > threshold.min && parsedRate < threshold.mid ||
            parsedRate < 0) {
          return threshold.thresholdName == 'MI Score'
              ? AppColors.yellowKMK
              : AppColors.redKMK;
        } else {
          return AppColors.greyKMK;
        }
      case 'Exact':
        return parsedRate != threshold.max
            ? AppColors.redKMK
            : AppColors.greenKMK;
      default:
        return AppColors.greyKMK;
    }
  }
}
