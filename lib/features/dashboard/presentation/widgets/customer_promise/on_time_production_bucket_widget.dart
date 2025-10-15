import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../common/utils/map_color_util.dart';
import '../../../../../common/utils/number_util.dart';
import '../../../../../core/configs/router/app_router.dart';
import '../../../../../core/configs/theme/app_colors.dart';
import '../../../../../core/domain/entities/threshold_entity.dart';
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

        if (state is FetchDashboardSummariesLoaded) {
          final isUserAccessNull = authBloc.userAccess == null;
          final canAccessFotp = isUserAccessNull
              ? authBloc.user.access.fotp
              : authBloc.userAccess!.fotp;
          final fotp = state.summaries.firstWhere((e) => e.name == 'fotp');
          final overtimeCost = state.summaries
              .firstWhere((e) => e.name.toLowerCase() == 'costovertime');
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

        if (state is FetchDashboardSummariesMapLoaded) {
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
    final overtimeCostColor = !isDataNull
        ? MapColorUtil.instance.mapColor(overtimeCost!.rate, threshold!)
        : context.colors.greyKMK;

    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: context.colors.borderColor,
          width: 0.8,
        ),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          // BoxShadow(
          //   offset: const Offset(0, 5),
          //   color: context.colors.greyShadow1Color.withValues(alpha: 0.2),
          //   blurRadius: 30,
          // ),
          // BoxShadow(
          //   color: context.colors.greyShadow2Color.withValues(alpha: 0.25),
          //   blurRadius: 20,
          // ),
          BoxShadow(
            color: AppColors.greyShadow2Color.withValues(alpha: 0.25),
            blurRadius: 20,
          ),
        ],
        color: context.colors.cardSurfaceSoft,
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
                                color: context.colors.onSurface,
                                fontSize: 14,
                                letterSpacing: -0.02,
                              ),
                            ),
                            TextSpan(
                              text: ' / ',
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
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
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                    Text(
                      overtimeCost?.rate ?? 'N/A',
                      style: TextStyle(
                        color: overtimeCostColor == context.colors.greyKMK
                            ? context.colors.resultTextColor
                            : overtimeCostColor,
                        fontSize: 36,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.02,
                      ),
                    ),
                  ],
                ),
                // Right Section
                Text(
                  isOverBudget(overtimeCost) ? 'Over Budget' : 'On Budget',
                  style: TextStyle(
                    color: isOverBudget(overtimeCost)
                        ? context.colors.redKMK
                        : context.colors.greenKMK,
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
  }
}
