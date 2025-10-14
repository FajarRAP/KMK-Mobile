import 'package:flutter/material.dart';

import '../../../../common/utils/map_color_util.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/cost_budget_entity.dart';

class CostBudgetUtil {
  static Color determineBucketColor(
    BuildContext context,
    List<CostBudgetEntity> costBudgets,
    ThresholdEntity threshold,
  ) {
    final colors = costBudgets.map((costBudget) {
      return MapColorUtil.instance.mapColor(costBudget.rate, threshold);
    }).toList();

    final isAnyRed = colors.any((color) => color == context.colors.redKMK);
    final isAnyYellow =
        colors.any((color) => color == context.colors.yellowKMK);
    final isAllGreen =
        colors.every((color) => color == context.colors.greenKMK);

    if (isAnyRed) {
      return context.colors.redKMK;
    } else if (isAnyYellow) {
      return context.colors.yellowKMK;
    } else if (isAllGreen) {
      return context.colors.greenKMK;
    } else {
      return context.colors.greyKMK;
    }
  }
}
