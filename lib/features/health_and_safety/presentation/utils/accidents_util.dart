import 'package:flutter/material.dart';

import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/accidents_by_organization/accidents_summary_entity.dart';

class AccidentsUtil {
  static Color mapBucketColor(
    BuildContext context,
    AccidentsSummaryEntity accidentsSummary,
    ThresholdEntity threshold,
  ) {
    final medium = accidentsSummary.medium;
    final serious = accidentsSummary.serious;
    final fatality = accidentsSummary.fatality;

    final severities = [medium, serious, fatality];

    if (severities.any((severity) => severity != threshold.max)) {
      return context.colors.redKMK;
    } else {
      return context.colors.greenKMK;
    }
  }
}
