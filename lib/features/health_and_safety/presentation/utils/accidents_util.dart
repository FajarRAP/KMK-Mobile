import 'package:flutter/material.dart';

import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../domain/entities/accidents_by_organization/accidents_summary_entity.dart';

class AccidentsUtil {
  static Color mapBucketColor(
      AccidentsSummaryEntity accidentsSummary, ThresholdEntity threshold) {
    final medium = accidentsSummary.medium;
    final serious = accidentsSummary.serious;
    final fatality = accidentsSummary.fatality;

    final severities = [medium, serious, fatality];

    if (severities.any((severity) => severity != threshold.max)) {
      return AppColors.redKMK;
    } else {
      return AppColors.greenKMK;
    }
  }
}
