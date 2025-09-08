import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kmk/common/utils/number_util.dart';
import 'package:kmk/common/widgets/divider_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/dashboard/domain/entities/target_entity.dart';
import 'package:kmk/features/dashboard/presentation/widgets/access_locked_widget.dart';
import 'package:kmk/features/dashboard/presentation/widgets/percentage_rate_widget.dart';

import '../../../../../core/enums/enums.dart';
import '../../bloc/dashboard_bloc.dart';

class CostVsBudgetBucketWidget extends StatelessWidget {
  final String startDate;
  final String endDate;

  const CostVsBudgetBucketWidget({
    super.key,
    required this.startDate,
    required this.endDate,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        if (state is DashboardGetSummaryDashboardLoading ||
            state is DashboardGetSummaryDashboardFailure) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: AppColors.borderColor, width: 0.7),
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  offset: const Offset(0, 5),
                  color: AppColors.greyShadow1Color.withValues(alpha: 0.2),
                  blurRadius: 30,
                ),
                BoxShadow(
                  color: AppColors.greyShadow2Color.withValues(alpha: 0.25),
                  blurRadius: 20,
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  height: 25,
                  padding: const EdgeInsets.only(left: 12),
                  decoration: const BoxDecoration(
                    color: AppColors.greyKMK,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                    ),
                  ),
                  child: const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Cost vs Budget (\$/Pr)',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              spacing: 3,
                              children: [
                                Text(
                                  'Labor',
                                  style: TextStyle(
                                    color: AppColors.softGreyColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    letterSpacing: -0.02,
                                  ),
                                ),
                                PercentageRateWidget(
                                  targetName: TargetName.labor,
                                  percentage: '0%',
                                ),
                              ],
                            ),
                            Text(
                              '\$0.0000',
                              style: TextStyle(
                                color: AppColors.blackKMK,
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.02,
                              ),
                            ),
                            Text(
                              '/ \$0.0000',
                              style: TextStyle(
                                color: AppColors.softGreyColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                letterSpacing: -0.02,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        'On Budget',
                        style: TextStyle(
                          color: AppColors.blackKMK,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.02,
                        ),
                      ),
                    ],
                  ),
                ),
                const DividerWidget(),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              spacing: 3,
                              children: [
                                Text(
                                  'Material',
                                  style: TextStyle(
                                    color: AppColors.softGreyColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    letterSpacing: -0.02,
                                  ),
                                ),
                                PercentageRateWidget(
                                  targetName: TargetName.material,
                                  percentage: '0%',
                                ),
                              ],
                            ),
                            Text(
                              '\$0.0000',
                              style: TextStyle(
                                color: AppColors.blackKMK,
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.02,
                              ),
                            ),
                            Text(
                              '/ \$0.0000',
                              style: TextStyle(
                                color: AppColors.softGreyColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                letterSpacing: -0.02,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        'On Budget',
                        style: TextStyle(
                          color: AppColors.blackKMK,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.02,
                        ),
                      ),
                    ],
                  ),
                ),
                const DividerWidget(),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            spacing: 3,
                            children: [
                              Text(
                                'Overhead',
                                style: TextStyle(
                                  color: AppColors.softGreyColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: -0.02,
                                ),
                              ),
                              PercentageRateWidget(
                                targetName: TargetName.overhead,
                                percentage: '0%',
                              ),
                            ],
                          ),
                          Text(
                            '\$0.0000',
                            style: TextStyle(
                              color: AppColors.blackKMK,
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.02,
                            ),
                          ),
                          Text(
                            '/ \$0.0000',
                            style: TextStyle(
                              color: AppColors.softGreyColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              letterSpacing: -0.02,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        'On Budget',
                        style: TextStyle(
                          color: AppColors.blackKMK,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.02,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        } else if (state is DashboardGetSummaryDashboardSuccess) {
          final canAccessCostBudget = state.accessCredentials.costBudget;
          final bucketColor = state.calculatedDashboard.costBudgetBucket.color;
          final costLabor =
              state.calculatedDashboard.costBudgetBucket.costLabor;
          final costMaterial =
              state.calculatedDashboard.costBudgetBucket.costMaterial;
          final costOverhead =
              state.calculatedDashboard.costBudgetBucket.costOverhead;

          return GestureDetector(
            onTap: () => !canAccessCostBudget
                ? context.pushNamed(
                    'cost-budget',
                    queryParameters: {
                      'startDate': startDate,
                      'endDate': endDate,
                    },
                  )
                : null,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: AppColors.borderColor, width: 0.7),
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, 5),
                    color: AppColors.greyShadow1Color.withValues(alpha: 0.2),
                    blurRadius: 30,
                  ),
                  BoxShadow(
                    color: AppColors.greyShadow2Color.withValues(alpha: 0.25),
                    blurRadius: 20,
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Column(
                    children: [
                      Container(
                        height: 25,
                        padding: const EdgeInsets.only(left: 12),
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(8),
                            topRight: Radius.circular(8),
                          ),
                          color: switch (bucketColor) {
                            ThresholdColor.green => AppColors.greenKMK,
                            ThresholdColor.red => AppColors.redKMK,
                            ThresholdColor.yellow => AppColors.yellowKMK,
                            _ => AppColors.greyKMK,
                          },
                        ),
                        child: const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Cost vs Budget (\$/Pr)',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 10,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    spacing: 3,
                                    children: [
                                      const Text(
                                        'Labor',
                                        style: TextStyle(
                                          color: AppColors.softGreyColor,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                          letterSpacing: -0.02,
                                        ),
                                      ),
                                      PercentageRateWidget(
                                        targetName: TargetName.labor,
                                        percentage: costLabor.lastResult,
                                      ),
                                    ],
                                  ),
                                  Text(
                                    '\$${costLabor.result}',
                                    style: const TextStyle(
                                      color: AppColors.blackKMK,
                                      fontSize: 24,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: -0.02,
                                    ),
                                  ),
                                  Text(
                                    '/ \$${costLabor.target}',
                                    style: const TextStyle(
                                      color: AppColors.softGreyColor,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      letterSpacing: -0.02,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              NumberUtil.convertStringToDouble(
                                        costOverhead.result,
                                      ) >
                                      NumberUtil.convertStringToDouble(
                                        costOverhead.target,
                                      )
                                  ? 'Over Budget'
                                  : 'On Budget',
                              style: TextStyle(
                                color:
                                    NumberUtil.convertStringToDouble(
                                          costOverhead.result,
                                        ) >
                                        NumberUtil.convertStringToDouble(
                                          costOverhead.target,
                                        )
                                    ? AppColors.redKMK
                                    : AppColors.greenKMK,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                letterSpacing: -0.02,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const DividerWidget(),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 10,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    spacing: 3,
                                    children: [
                                      const Text(
                                        'Material',
                                        style: TextStyle(
                                          color: AppColors.softGreyColor,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                          letterSpacing: -0.02,
                                        ),
                                      ),
                                      PercentageRateWidget(
                                        targetName: TargetName.material,
                                        percentage: costMaterial.lastResult,
                                      ),
                                    ],
                                  ),
                                  Text(
                                    '\$${costMaterial.result}',
                                    style: const TextStyle(
                                      color: AppColors.blackKMK,
                                      fontSize: 24,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: -0.02,
                                    ),
                                  ),
                                  Text(
                                    '/ \$${costMaterial.target}',
                                    style: const TextStyle(
                                      color: AppColors.softGreyColor,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                      letterSpacing: -0.02,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              NumberUtil.convertStringToDouble(
                                        costOverhead.result,
                                      ) >
                                      NumberUtil.convertStringToDouble(
                                        costOverhead.target,
                                      )
                                  ? 'Over Budget'
                                  : 'On Budget',
                              style: TextStyle(
                                color:
                                    NumberUtil.convertStringToDouble(
                                          costOverhead.result,
                                        ) >
                                        NumberUtil.convertStringToDouble(
                                          costOverhead.target,
                                        )
                                    ? AppColors.redKMK
                                    : AppColors.greenKMK,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                letterSpacing: -0.02,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const DividerWidget(),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 10,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  spacing: 3,
                                  children: [
                                    const Text(
                                      'Overhead',
                                      style: TextStyle(
                                        color: AppColors.softGreyColor,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        letterSpacing: -0.02,
                                      ),
                                    ),
                                    PercentageRateWidget(
                                      targetName: TargetName.overhead,
                                      percentage: costOverhead.lastResult,
                                    ),
                                  ],
                                ),
                                Text(
                                  '\$${costOverhead.result}',
                                  style: const TextStyle(
                                    color: AppColors.blackKMK,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.02,
                                  ),
                                ),
                                Text(
                                  '/ \$${costOverhead.target}',
                                  style: const TextStyle(
                                    color: AppColors.softGreyColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    letterSpacing: -0.02,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              NumberUtil.convertStringToDouble(
                                        costOverhead.result,
                                      ) >
                                      NumberUtil.convertStringToDouble(
                                        costOverhead.target,
                                      )
                                  ? 'Over Budget'
                                  : 'On Budget',
                              style: TextStyle(
                                color:
                                    NumberUtil.convertStringToDouble(
                                          costOverhead.result,
                                        ) >
                                        NumberUtil.convertStringToDouble(
                                          costOverhead.target,
                                        )
                                    ? AppColors.redKMK
                                    : AppColors.greenKMK,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                letterSpacing: -0.02,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  canAccessCostBudget
                      ? const AccessLockedWidget()
                      : const SizedBox.shrink(),
                ],
              ),
            ),
          );
        }

        return const SizedBox();
      },
    );
  }
}
