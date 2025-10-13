import 'package:flutter/material.dart';

import '../../../../common/utils/map_color_util.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../domain/entities/cost_budget_entity.dart';

class CostBudgetUtil {
  static Color determineBucketColor(
      List<CostBudgetEntity> costBudgets, ThresholdEntity threshold) {
    final colors = costBudgets.map((costBudget) {
      return MapColorUtil.instance.mapColor(costBudget.rate, threshold);
    }).toList();

    final isAnyRed = colors.any((color) => color == AppColors.redKMK);
    final isAnyYellow = colors.any((color) => color == AppColors.yellowKMK);
    final isAllGreen = colors.every((color) => color == AppColors.greenKMK);

    if (isAnyRed) {
      return AppColors.redKMK;
    } else if (isAnyYellow) {
      return AppColors.yellowKMK;
    } else if (isAllGreen) {
      return AppColors.greenKMK;
    } else {
      return AppColors.greyKMK;
    }
  }
}
