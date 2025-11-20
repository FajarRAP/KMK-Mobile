import 'dart:developer';

import 'package:flutter/material.dart';

import '../../core/configs/router/app_router.dart';
import '../../core/configs/theme/app_colors.dart';
import '../../core/domain/entities/threshold_entity.dart';
import '../../core/shared/shared_methods.dart';

/// Returns a color based on the given [value] and [threshold].
class MapColorUtil {
  const MapColorUtil._();

  static const MapColorUtil instance = const MapColorUtil._();

  Color mapColor(String value, ThresholdEntity threshold) {
    final context = navigatorKey.currentContext;

    if (context == null) return AppColors.greyKMK;

    final parsedRate = value.removePercentToDouble;
    log('parsedRate: $parsedRate', name: '${threshold.thresholdName}');

    switch (threshold.thresholdType) {
      case 'Under':
        /*  if (parsedRate == 0.0) {
          return context.colors.greyKMK;
        } else */
        if (parsedRate >= threshold.max) {
          return context.colors.redKMK;
        } else if (parsedRate >= threshold.mid && parsedRate < threshold.max) {
          return context.colors.yellowKMK;
        } else if (parsedRate > threshold.min && parsedRate < threshold.mid) {
          return context.colors.greenKMK;
        } else {
          return context.colors.greyKMK;
        }
      case 'Over':
        /* if (parsedRate == 0.0) {
          return context.colors.greyKMK;
        } else */
        if (parsedRate >= threshold.max) {
          return context.colors.greenKMK;
        } else if (parsedRate >= threshold.mid && parsedRate < threshold.max) {
          return threshold.thresholdName == 'MI Score'
              ? context.colors.redKMK
              : context.colors.yellowKMK;
        } else if (parsedRate > threshold.min && parsedRate < threshold.mid ||
            parsedRate < 0) {
          return threshold.thresholdName == 'MI Score'
              ? context.colors.yellowKMK
              : context.colors.redKMK;
        } else {
          return context.colors.greyKMK;
        }
      case 'Exact':
        return parsedRate != threshold.max
            ? context.colors.redKMK
            : context.colors.greenKMK;
      default:
        return context.colors.greyKMK;
    }
  }

  Color mapDefectRateFTT(
    BuildContext context,
    String value,
    ThresholdEntity threshold,
  ) {
    final parsedRate = value.removePercentToDouble;
    if (value == 'N/A') return context.colors.greyKMK;

    return switch (threshold.thresholdType) {
      'Under' =>
        parsedRate < threshold.max
            ? context.colors.greenKMK
            : context.colors.redKMK,
      'Over' =>
        parsedRate < threshold.max
            ? context.colors.redKMK
            : context.colors.greenKMK,
      _ => context.colors.greyKMK,
    };
  }
}
