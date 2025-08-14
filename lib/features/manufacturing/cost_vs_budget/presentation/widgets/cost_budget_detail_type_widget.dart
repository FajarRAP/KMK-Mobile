import 'package:flutter/material.dart';
import 'package:kmk/common/utils/formatter_util.dart';
import 'package:kmk/common/utils/number_util.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/core/enums/enums.dart';
import 'package:kmk/features/manufacturing/cost_vs_budget/domain/entities/cost_budget_type_entity.dart';

class CostBudgetDetailTypeWidget extends StatelessWidget {
  final CostBudgetTypeEntity type;

  const CostBudgetDetailTypeWidget({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(10, 10, 10, 0),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderColor, width: 0.7),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(blurRadius: 25, color: Colors.black.withValues(alpha: 0.2)),
          BoxShadow(
            blurRadius: 10,
            color: Colors.black.withValues(alpha: 0.05),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppColors.borderColor, width: 0.5),
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              child: Text(
                FormatterUtil.capitalizeFirstLetter(type.type),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.blackKMK,
                ),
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
                        const Text(
                          'Actual (\$/Pair)',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            color: AppColors.blackKMK,
                            fontSize: 12,
                          ),
                        ),
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: type.result,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.blackColor,
                                  fontSize: 20,
                                  letterSpacing: -0.03,
                                ),
                              ),
                              TextSpan(
                                text: '/ ${type.plan}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.softGreyColor,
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
                      NumberUtil.convertStringToDouble(type.result) >
                              NumberUtil.convertStringToDouble(type.plan)
                          ? 'Over Budget'
                          : 'On Budget',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: switch (type.color) {
                          ThresholdColor.green => AppColors.greenKMK,
                          ThresholdColor.yellow => AppColors.yellowKMK,
                          ThresholdColor.red => AppColors.redKMK,
                          _ => AppColors.blackKMK,
                        },
                        fontSize: 14,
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
                          type.result.toString(),
                          type.plan.toString(),
                        ),
                      ),
                      duration: const Duration(milliseconds: 800),
                      curve: Curves.easeOut,
                      builder: (context, value, child) {
                        return LinearProgressIndicator(
                          backgroundColor: AppColors.linearProgressBgColor,
                          minHeight: 14,
                          borderRadius: BorderRadius.circular(20),
                          value: value,
                          valueColor: switch (type.color) {
                            ThresholdColor.green =>
                              const AlwaysStoppedAnimation<Color>(
                                AppColors.greenKMK,
                              ),
                            ThresholdColor.red =>
                              const AlwaysStoppedAnimation<Color>(
                                AppColors.redKMK,
                              ),
                            ThresholdColor.yellow =>
                              const AlwaysStoppedAnimation<Color>(
                                AppColors.yellowKMK,
                              ),
                            _ => const AlwaysStoppedAnimation<Color>(
                              AppColors.greyKMK,
                            ),
                          },
                        );
                      },
                    ),
                    Text(
                      type.rate,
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
