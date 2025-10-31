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

    if (serious > 0 || fatality > 0) {
      return context.colors.redKMK;
    }

    if (medium > 0 && serious == 0 && fatality == 0) {
      return context.colors.yellowKMK;
    }

    return context.colors.greenKMK;
  }
}
