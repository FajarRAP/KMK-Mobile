import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../common/utils/map_color_util.dart';
import '../../../../../../core/configs/constants/constants.dart';
import '../../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../../core/presentation/widgets/animated_linear_progress_indicator.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../domain/entities/cost_budget_entity.dart';

class CostBudgetByCategoryCardItem extends StatelessWidget {
  const CostBudgetByCategoryCardItem({
    super.key,
    required this.costBudget,
    required this.threshold,
  });

  final CostBudgetEntity costBudget;
  final ThresholdEntity threshold;

  @override
  Widget build(BuildContext context) {
    final color = MapColorUtil.instance.mapColor(costBudget.rate, threshold);

    return Container(
      decoration: context.cardDecoration.copyWith(
        color: context.colors.cardColor,
        boxShadow: BoxShadows.cardBoxShadow25,
      ),
      child: Column(
        children: [
          Container(
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: context.colors.borderColor,
                  width: .5,
                ),
              ),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(10),
              ),
            ),
            child: Text(
              costBudget.type.toTitleCase,
              style: TextStyle(
                color: context.colors.resultTextColor,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              spacing: 12,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 8,
                      children: [
                        Text(
                          'Actual (\$/Pair)',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            color: context.colors.resultTextColor,
                            fontSize: 12,
                          ),
                        ),
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: costBudget.result,
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  color: context.colors.resultTextColor,
                                  fontSize: 20,
                                  letterSpacing: -0.03,
                                ),
                              ),
                              TextSpan(
                                text: '/ ${costBudget.plan}',
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  color: context.colors.softGreyColor,
                                  fontSize: 12,
                                  letterSpacing: -0.03,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Text(
                      costBudget.result.toDouble > costBudget.plan.toDouble
                          ? 'Over Budget'
                          : 'On Budget',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: color,
                        fontSize: 14.sp,
                        letterSpacing: -0.03,
                      ),
                    ),
                  ],
                ),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    AnimatedLinearProgressIndicator(
                      result: costBudget.result,
                      target: costBudget.plan,
                      color: color,
                    ),
                    Text(
                      costBudget.rate,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
