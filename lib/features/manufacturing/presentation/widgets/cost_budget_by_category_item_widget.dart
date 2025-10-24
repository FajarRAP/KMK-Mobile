import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/utils/formatter_util.dart';
import '../../../../common/utils/map_color_util.dart';
import '../../../../common/utils/number_util.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/cost_budget_entity.dart';

class CostBudgetByCategoryItemWidget extends StatelessWidget {
  const CostBudgetByCategoryItemWidget({
    super.key,
    required this.costBudget,
    required this.threshold,
  });

  final CostBudgetEntity costBudget;
  final ThresholdEntity threshold;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(10.w, 10.h, 10.w, 0),
      decoration: BoxDecoration(
        color: context.colors.cardColor,
        border: Border.all(color: context.colors.borderColor, width: 0.7.w),
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(
              blurRadius: 25.r, color: Colors.black.withValues(alpha: 0.2)),
          BoxShadow(
            blurRadius: 10.r,
            color: Colors.black.withValues(alpha: 0.05),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border(
                bottom:
                    BorderSide(color: context.colors.borderColor, width: 0.5.w),
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.r),
                topRight: Radius.circular(10.r),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
              child: Text(
                FormatterUtil.capitalizeFirstLetter(costBudget.type),
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: context.colors.resultTextColor,
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(10.r),
            child: Column(
              spacing: 12.h,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 8.h,
                      children: [
                        Text(
                          'Actual (\$/Pair)',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            color: context.colors.resultTextColor,
                            fontSize: 12.sp,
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
                                  fontSize: 20.sp,
                                  letterSpacing: -0.03,
                                ),
                              ),
                              TextSpan(
                                text: '/ ${costBudget.plan}',
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.softGreyColor,
                                  fontSize: 12.sp,
                                  letterSpacing: -0.03,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Text(
                      NumberUtil.convertStringToDouble(costBudget.result) >
                              NumberUtil.convertStringToDouble(costBudget.plan)
                          ? 'Over Budget'
                          : 'On Budget',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: MapColorUtil.instance
                            .mapColor(costBudget.rate, threshold),
                        fontSize: 14.sp,
                        letterSpacing: -0.03,
                      ),
                    ),
                  ],
                ),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    TweenAnimationBuilder<double>(
                      tween: Tween<double>(
                        begin: 0.0,
                        end: NumberUtil.calculateDecimalRatio(
                          costBudget.result.toString(),
                          costBudget.plan.toString(),
                        ),
                      ),
                      duration: const Duration(seconds: 1),
                      curve: Curves.easeOut,
                      builder: (context, value, child) {
                        return LinearProgressIndicator(
                          backgroundColor: context.colors.linearProgressBgColor,
                          minHeight: 14.sp,
                          borderRadius: BorderRadius.circular(20.r),
                          value: value,
                          valueColor: AlwaysStoppedAnimation(
                            MapColorUtil.instance
                                .mapColor(costBudget.rate, threshold),
                          ),
                        );
                      },
                    ),
                    Text(
                      costBudget.rate,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 12.sp,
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
