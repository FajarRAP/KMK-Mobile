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

class FirstTimeThroughBucketWidget extends StatelessWidget {
  const FirstTimeThroughBucketWidget({super.key});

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
          final canAccessFtt = isUserAccessNull
              ? authBloc.user.access.ftt
              : authBloc.userAccess!.ftt;
          final firstTimeThrough =
              state.summaries.firstWhere((e) => e.name.toLowerCase() == 'ftt');
          final threshold = state.thresholds
              .firstWhere((e) => e.thresholdName.toLowerCase() == 'ftt');

          return GestureDetector(
            onTap: !canAccessFtt
                ? null
                : () => context.pushNamed(firstTimeThroughRoute),
            child: Stack(
              children: [
                _BucketCard(
                  firstTimeThrough: firstTimeThrough,
                  threshold: threshold,
                ),
                if (!canAccessFtt) const AccessLockedWidget(),
              ],
            ),
          );
        }

        if (state is FetchDashboardSummariesMapLoaded) {
          final isUserAccessNull = authBloc.userAccess == null;
          final canAccessFtt = isUserAccessNull
              ? authBloc.user.access.ftt
              : authBloc.userAccess!.ftt;
          final firstTimeThrough = state.summaries['ftt']!;
          final threshold = state.thresholds
              .firstWhere((e) => e.thresholdName.toLowerCase() == 'ftt');

          return GestureDetector(
            onTap: !canAccessFtt
                ? null
                : () => context.pushNamed(firstTimeThroughRoute),
            child: Stack(
              children: [
                _BucketCard(
                  firstTimeThrough: firstTimeThrough,
                  threshold: threshold,
                ),
                if (!canAccessFtt) const AccessLockedWidget(),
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
    this.firstTimeThrough,
    this.threshold,
  });

  final SummaryEntity? firstTimeThrough;
  final ThresholdEntity? threshold;

  @override
  Widget build(BuildContext context) {
    final isDataNull = firstTimeThrough == null && threshold == null;
    final bucketColor = !isDataNull
        ? MapColorUtil.instance.mapColor(firstTimeThrough!.rate, threshold!)
        : context.colors.greyKMK;

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: context.colors.borderColor, width: 0.7),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          // BoxShadow(
          //   offset: const Offset(0, 4),
          //   color: AppColors.blackShadowColor.withValues(alpha: 0.07),
          //   blurRadius: 100,
          // ),
          BoxShadow(
            color: AppColors.greyShadow2Color.withValues(alpha: 0.25),
            blurRadius: 20,
          ),
        ],
        color: context.colors.cardSurfaceSoft,
      ),
      child: Column(
        children: [
          BucketHeader(
            title: 'First Time Through',
            bucketColor: bucketColor,
          ),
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
                              color: context.colors.onSurfaceSoft,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              letterSpacing: -0.02,
                            ),
                          ),
                          PercentageRateWidget(
                            targetName: TargetName.ftt,
                            percentage: firstTimeThrough?.lastResult ?? '0%',
                          ),
                        ],
                      ),
                      Text(
                        firstTimeThrough?.rate ?? 'N/A',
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
                              text: firstTimeThrough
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
                            const TextSpan(
                              text: ' / ',
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                color: AppColors.softGreyColor,
                                fontSize: 14,
                                letterSpacing: -0.02,
                              ),
                            ),
                            TextSpan(
                              text: firstTimeThrough
                                      ?.target.toThousandSeparator ??
                                  '0',
                              style: const TextStyle(
                                fontFamily: 'Inter',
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
                          AnimatedLinearProgressIndicator(
                            result: firstTimeThrough?.result ?? '0',
                            target: firstTimeThrough?.target ?? '0',
                            color: bucketColor,
                          ),
                          Text(
                            NumberUtil.calculatePercentage(
                              firstTimeThrough?.result ?? '0',
                              firstTimeThrough?.target ?? '0',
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
    );
  }
}
