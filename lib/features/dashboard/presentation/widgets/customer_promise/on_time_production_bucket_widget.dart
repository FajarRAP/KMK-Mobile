import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../common/utils/map_color_util.dart';
import '../../../../../common/utils/number_util.dart';
import '../../../../../core/configs/router/app_router.dart';
import '../../../../../core/configs/theme/app_colors.dart';
import '../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../core/presentation/blocs/theme/theme_bloc.dart';
import '../../../../../core/presentation/widgets/animated_linear_progress_indicator.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../domain/entities/summary_entity.dart';
import '../../../domain/entities/target_entity.dart';
import '../../bloc/dashboard_bloc.dart';
import '../access_locked_widget.dart';
import '../bucket_header.dart';
import '../percentage_rate_widget.dart';

class OnTimeProductionBucketWidget extends StatelessWidget {
  const OnTimeProductionBucketWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final authBloc = context.read<AuthBloc>();

    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        if (state is FetchDashboardSummariesLoading ||
            state is FetchDashboardSummariesError) {
          return const _BucketCard();
        }

        if (state is FetchDashboardSummariesMapLoaded) {
          if (state.summaries.isEmpty || state.thresholds.isEmpty) {
            return const _BucketCard();
          }

          final isUserAccessNull = authBloc.userAccess == null;
          final canAccessFotp = isUserAccessNull
              ? authBloc.user.access.fotp
              : authBloc.userAccess!.fotp;
          final fotp = state.summaries['fotp']!;
          final overtimeCost = state.summaries['costovertime']!;
          final threshold = state.thresholds.firstWhere((e) =>
              e.category.toLowerCase() == 'fotp' &&
              e.thresholdName.toLowerCase() == 'fotp');

          return GestureDetector(
            onTap: !canAccessFotp
                ? null
                : () => context.pushNamed(onTimeProductionRoute),
            child: Stack(
              children: [
                _BucketCard(
                  onTimeProduction: fotp,
                  overtimeCost: overtimeCost,
                  threshold: threshold,
                ),
                if (!canAccessFotp) const AccessLockedWidget(),
              ],
            ),
          );
        }

        return const SizedBox();
      },
    );
  }
}

class _BucketCard extends StatelessWidget {
  const _BucketCard({
    this.onTimeProduction,
    this.overtimeCost,
    this.threshold,
  });

  final SummaryEntity? onTimeProduction;
  final SummaryEntity? overtimeCost;
  final ThresholdEntity? threshold;

  @override
  Widget build(BuildContext context) {
    final isDataNull =
        onTimeProduction == null && overtimeCost == null && threshold == null;
    final bucketColor = !isDataNull
        ? MapColorUtil.instance.mapColor(onTimeProduction!.rate, threshold!)
        : context.colors.greyKMK;
    final overtimeCostColor = isOverBudget(overtimeCost)
        ? context.colors.redKMK
        : context.colors.greenKMK;

    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: context.colors.borderColor,
          width: 0.8,
        ),
        borderRadius: BorderRadius.circular(8),
        boxShadow: context.read<ThemeBloc>().theme == ThemeMode.light
            ? [
                BoxShadow(
                  color: AppColors.greyShadow2Color.withValues(alpha: 0.25),
                  blurRadius: 20,
                ),
              ]
            : null,
        color: context.colors.cardColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BucketHeader(
            title: 'On Time Production',
            bucketColor: bucketColor,
          ),
          // On Time Production
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 10,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Left Section
                Expanded(
                  flex: 9,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        spacing: 3,
                        children: [
                          Text(
                            'Rate',
                            style: TextStyle(
                              color: context.colors.softGreyColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              letterSpacing: -0.02,
                            ),
                          ),
                          PercentageRateWidget(
                            targetName: TargetName.fotp,
                            percentage: onTimeProduction?.lastResult ?? '0%',
                          ),
                        ],
                      ),
                      Text(
                        onTimeProduction?.rate ?? 'N/A',
                        style: TextStyle(
                          color: bucketColor == context.colors.greyKMK
                              ? context.colors.resultTextColor
                              : bucketColor,
                          fontSize: 36,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.02,
                        ),
                      ),
                    ],
                  ),
                ),
                // Right Section
                Expanded(
                  flex: 8,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: onTimeProduction
                                      ?.result.toThousandSeparator ??
                                  '0',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w600,
                                color: context.colors.resultTextColor,
                                fontSize: 14,
                                letterSpacing: -0.02,
                              ),
                            ),
                            TextSpan(
                              text: ' / ',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: context.colors.softGreyColor,
                                fontSize: 14,
                                letterSpacing: -0.02,
                              ),
                            ),
                            TextSpan(
                              text: onTimeProduction
                                      ?.result.toThousandSeparator ??
                                  '0',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w400,
                                color: context.colors.softGreyColor,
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
                          AnimatedLinearProgressIndicator(
                            result: onTimeProduction?.result ?? '0',
                            target: onTimeProduction?.target ?? '0',
                            color: bucketColor,
                          ),
                          Text(
                            NumberUtil.calculatePercentage(
                              onTimeProduction?.result ?? '0',
                              onTimeProduction?.target ?? '0',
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
          Divider(
            color: context.colors.borderColor,
            height: 1,
          ),
          // Overtime Cost
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 10,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Left Section
                Expanded(
                  flex: 9,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 5,
                    children: [
                      Row(
                        spacing: 3,
                        children: [
                          Text(
                            'Overtime Cost',
                            style: TextStyle(
                              color: context.colors.softGreyColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              letterSpacing: -0.02,
                            ),
                          ),
                          PercentageRateWidget(
                            targetName: TargetName.costOvertime,
                            percentage: overtimeCost?.lastResult ?? '0%',
                          ),
                        ],
                      ),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text:
                                  '\$${overtimeCost?.result.toThousandSeparator ?? '0'}',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w700,
                                color: overtimeCost?.result == null ||
                                        overtimeCost?.result == '0'
                                    ? context.colors.resultTextColor
                                    : overtimeCostColor,
                                fontSize: 34.sp,
                                letterSpacing: -0.02,
                              ),
                            ),
                            TextSpan(
                              text:
                                  ' / \$${overtimeCost?.target.toThousandSeparator ?? '0'}',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w500,
                                color: context.colors.softGreyColor,
                                fontSize: 14.sp,
                                letterSpacing: -0.02,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // Right Section
                Expanded(
                  flex: 4,
                  child: Text(
                    isOverBudget(overtimeCost) ? 'Over Budget' : 'On Budget',
                    textAlign: TextAlign.end,
                    style: TextStyle(
                      color: isOverBudget(overtimeCost)
                          ? context.colors.redKMK
                          : context.colors.greenKMK,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.02,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
