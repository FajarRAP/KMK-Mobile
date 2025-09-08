import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kmk/features/dashboard/domain/entities/target_entity.dart';

import '../../../../../common/utils/number_util.dart';
import '../../../../../core/configs/theme/app_colors.dart';
import '../../../../../core/enums/enums.dart';
import '../../bloc/dashboard_bloc.dart';
import '../access_locked_widget.dart';
import '../percentage_rate_widget.dart';

class ProductionBucketWidget extends StatelessWidget {
  final String startDate;
  final String endDate;

  const ProductionBucketWidget({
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
                  offset: const Offset(0, 4),
                  color: AppColors.blackShadowColor.withValues(alpha: 0.07),
                  blurRadius: 100,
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
                      'Production',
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
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              spacing: 3,
                              children: [
                                Text(
                                  'Rate',
                                  style: TextStyle(
                                    color: AppColors.softGreyColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    letterSpacing: -0.02,
                                  ),
                                ),
                                PercentageRateWidget(
                                  targetName: TargetName.production,
                                  percentage: '0%',
                                ),
                              ],
                            ),
                            Text(
                              'N/A',
                              style: TextStyle(
                                color: AppColors.blackKMK,
                                fontSize: 36,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.02,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: '0',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.blackColor,
                                      fontSize: 14,
                                      letterSpacing: -0.02,
                                    ),
                                  ),
                                  TextSpan(
                                    text: ' / \$0',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.softGreyColor,
                                      fontSize: 14,
                                      letterSpacing: -0.02,
                                    ),
                                  ),
                                ],
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 10),
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                LinearProgressIndicator(
                                  backgroundColor:
                                      AppColors.linearProgressBgColor,
                                  minHeight: 14,
                                  borderRadius: BorderRadius.circular(20),
                                  value: 0,
                                ),
                                const Text(
                                  '-',
                                  style: TextStyle(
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
                ),
              ],
            ),
          );
        } else if (state is DashboardGetSummaryDashboardSuccess) {
          final canAccessProduction = state.accessCredentials.production;
          final bucketColor = state.calculatedDashboard.productionBucket.color;
          final production =
              state.calculatedDashboard.productionBucket.production;

          return GestureDetector(
            onTap: () => canAccessProduction
                ? context.pushNamed(
                    'production',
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
                    offset: const Offset(0, 4),
                    color: AppColors.blackShadowColor.withValues(alpha: 0.07),
                    blurRadius: 100,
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
                          color: switch (bucketColor) {
                            ThresholdColor.green => AppColors.greenKMK,
                            ThresholdColor.red => AppColors.redKMK,
                            ThresholdColor.yellow => AppColors.yellowKMK,
                            _ => AppColors.greyKMK,
                          },
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(8),
                            topRight: Radius.circular(8),
                          ),
                        ),
                        child: const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Production',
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
                                        'Rate',
                                        style: TextStyle(
                                          color: AppColors.softGreyColor,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                          letterSpacing: -0.02,
                                        ),
                                      ),
                                      PercentageRateWidget(
                                        targetName: TargetName.production,
                                        percentage: production.lastResult,
                                      ),
                                    ],
                                  ),
                                  Text(
                                    production.rate,
                                    style: const TextStyle(
                                      color: AppColors.blackKMK,
                                      fontSize: 36,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: -0.02,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text.rich(
                                    TextSpan(
                                      children: [
                                        TextSpan(
                                          text:
                                              NumberUtil.formatWithThousandsAndDecimal(
                                                production.result,
                                              ),
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.blackColor,
                                            fontSize: 14,
                                            letterSpacing: -0.02,
                                          ),
                                        ),
                                        TextSpan(
                                          text:
                                              ' / ${NumberUtil.formatWithThousandsAndDecimal(production.target)}',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.softGreyColor,
                                            fontSize: 14,
                                            letterSpacing: -0.02,
                                          ),
                                        ),
                                      ],
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 10),
                                  Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      TweenAnimationBuilder<double>(
                                        tween: Tween<double>(
                                          begin: 0.0,
                                          end: NumberUtil.calculateDecimalRatio(
                                            production.result,
                                            production.target,
                                          ),
                                        ),
                                        duration: const Duration(
                                          milliseconds: 800,
                                        ),
                                        curve: Curves.easeOut,
                                        builder: (context, value, child) {
                                          return LinearProgressIndicator(
                                            backgroundColor:
                                                AppColors.linearProgressBgColor,
                                            minHeight: 14,
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                            value: value,
                                            valueColor: switch (bucketColor) {
                                              ThresholdColor.green =>
                                                const AlwaysStoppedAnimation<
                                                  Color
                                                >(AppColors.greenKMK),
                                              ThresholdColor.red =>
                                                const AlwaysStoppedAnimation<
                                                  Color
                                                >(AppColors.redKMK),
                                              ThresholdColor.yellow =>
                                                const AlwaysStoppedAnimation<
                                                  Color
                                                >(AppColors.yellowKMK),
                                              _ =>
                                                const AlwaysStoppedAnimation<
                                                  Color
                                                >(AppColors.greyKMK),
                                            },
                                          );
                                        },
                                      ),
                                      Text(
                                        NumberUtil.calculatePercentage(
                                          production.result,
                                          production.target,
                                        ),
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
                      ),
                    ],
                  ),
                  !canAccessProduction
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
