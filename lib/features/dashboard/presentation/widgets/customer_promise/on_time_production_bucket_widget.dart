import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kmk/common/utils/number_util.dart';
import 'package:kmk/common/widgets/divider_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/dashboard/domain/entities/target_entity.dart';
import 'package:kmk/features/dashboard/presentation/widgets/percentage_rate_widget.dart';

import '../../../../../core/enums/enums.dart';
import '../../bloc/dashboard_bloc.dart';
import '../access_locked_widget.dart';

class OnTimeProductionBucketWidget extends StatelessWidget {
  const OnTimeProductionBucketWidget({
    super.key,
    required this.startDate,
    required this.endDate,
  });

  final String startDate;
  final String endDate;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        if (state is DashboardGetSummaryDashboardLoading ||
            state is DashboardGetSummaryDashboardFailure) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: AppColors.borderColor, width: 0.8),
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
              crossAxisAlignment: CrossAxisAlignment.start,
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
                      'On Time Production',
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
                                  targetName: TargetName.fotp,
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
                                    text: ' / 0',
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
                                    color: AppColors.blackKMK,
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
                const DividerWidget(),
                const SizedBox(height: 10),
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
                                'Overtime Cost',
                                style: TextStyle(
                                  color: AppColors.softGreyColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: -0.02,
                                ),
                              ),
                              PercentageRateWidget(
                                targetName: TargetName.costOvertime,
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
                const SizedBox(height: 10),
              ],
            ),
          );
        } else if (state is DashboardGetSummaryDashboardSuccess) {
          final canAccessFotp = state.accessCredentials.fotp;
          final bucketColor = state.calculatedDashboard.fotpBucket.color;
          final fotp = state.calculatedDashboard.fotpBucket.fotp;
          final costOvertime =
              state.calculatedDashboard.fotpBucket.costOvertime;

          return GestureDetector(
            onTap: () => canAccessFotp
                ? context.pushNamed(
                    'fotp',
                    queryParameters: {
                      'startDate': startDate,
                      'endDate': endDate,
                    },
                  )
                : null,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: AppColors.borderColor, width: 0.8),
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
                    crossAxisAlignment: CrossAxisAlignment.start,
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
                            'On Time Production',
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
                                        targetName: TargetName.fotp,
                                        percentage: fotp.lastResult,
                                      ),
                                    ],
                                  ),
                                  Text(
                                    fotp.rate,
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
                                          text: NumberUtil
                                              .formatWithThousandsAndDecimal(
                                            fotp.result,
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
                                              ' / ${NumberUtil.formatWithThousandsAndDecimal(fotp.target)}',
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
                                            fotp.result,
                                            fotp.target,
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
                                                    Color>(AppColors.greenKMK),
                                              ThresholdColor.red =>
                                                const AlwaysStoppedAnimation<
                                                    Color>(AppColors.redKMK),
                                              ThresholdColor.yellow =>
                                                const AlwaysStoppedAnimation<
                                                    Color>(AppColors.yellowKMK),
                                              _ => const AlwaysStoppedAnimation<
                                                  Color>(AppColors.greyKMK),
                                            },
                                          );
                                        },
                                      ),
                                      Text(
                                        NumberUtil.calculatePercentage(
                                          fotp.result,
                                          fotp.target,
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
                      const DividerWidget(),
                      const SizedBox(height: 10),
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
                                      'Overtime Cost',
                                      style: TextStyle(
                                        color: AppColors.softGreyColor,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        letterSpacing: -0.02,
                                      ),
                                    ),
                                    PercentageRateWidget(
                                      targetName: TargetName.costOvertime,
                                      percentage: costOvertime.lastResult,
                                    ),
                                  ],
                                ),
                                Text(
                                  costOvertime.rate,
                                  style: const TextStyle(
                                    color: AppColors.blackKMK,
                                    fontSize: 36,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.02,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              NumberUtil.convertStringToDouble(
                                        costOvertime.result,
                                      ) >
                                      NumberUtil.convertStringToDouble(
                                        costOvertime.target,
                                      )
                                  ? 'Over Budget'
                                  : 'On Budget',
                              style: TextStyle(
                                color: NumberUtil.convertStringToDouble(
                                          costOvertime.result,
                                        ) >
                                        NumberUtil.convertStringToDouble(
                                          costOvertime.target,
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
                      const SizedBox(height: 10),
                    ],
                  ),
                  !canAccessFotp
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
