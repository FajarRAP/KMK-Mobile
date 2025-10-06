import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../common/utils/map_color_util.dart';
import '../../../../../common/utils/number_util.dart';
import '../../../../../common/widgets/divider_widget.dart';
import '../../../../../core/configs/router/app_router.dart';
import '../../../../../core/configs/theme/app_colors.dart';
import '../../../../../core/presentation/widgets/animated_linear_progress_indicator.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../domain/entities/summary_entity.dart';
import '../../../domain/entities/target_entity.dart';
import '../../bloc/dashboard_bloc.dart';
import '../access_locked_widget.dart';
import '../bucket_header.dart';
import '../percentage_rate_widget.dart';

class SettingRatioBucketWidget extends StatelessWidget {
  const SettingRatioBucketWidget({super.key});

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
          final canAccessSettingRatio = authBloc.user.access.settingRatio;
          final threshold = state.thresholds
              .firstWhere((e) => e.category.toLowerCase() == 'setting ratio');
          final settingRatio = state.summaries
              .firstWhere((e) => e.name.toLowerCase() == 'settingratio');
          final spkAccuracy = state.summaries
              .firstWhere((e) => e.name.toLowerCase() == 'spkaccuracy');
          final bucketColor =
              MapColorUtil.mapColor(settingRatio.rate, threshold);

          return GestureDetector(
            onTap: !canAccessSettingRatio
                ? null
                : () => context.pushNamed(settingRatioRoute),
            child: Stack(
              children: [
                _BucketCard(
                  bucketColor: bucketColor,
                  settingRatio: settingRatio,
                  spkAccuracy: spkAccuracy,
                ),
                if (!canAccessSettingRatio) const AccessLockedWidget(),
              ],
            ),
          );
        }

        if (state is FetchDashboardSummariesMapLoaded) {
          final canAccessSettingRatio = authBloc.user.access.settingRatio;
          final settingRatio = state.summaries['settingratio']!;
          final spkAccuracy = state.summaries['spkaccuracy']!;
          final threshold = state.thresholds
              .firstWhere((e) => e.category.toLowerCase() == 'setting ratio');
          final bucketColor =
              MapColorUtil.mapColor(settingRatio.rate, threshold);

          return GestureDetector(
            onTap: !canAccessSettingRatio
                ? null
                : () => context.pushNamed(settingRatioRoute),
            child: Stack(
              children: [
                _BucketCard(
                  bucketColor: bucketColor,
                  settingRatio: settingRatio,
                  spkAccuracy: spkAccuracy,
                ),
                if (!canAccessSettingRatio) const AccessLockedWidget(),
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
    this.bucketColor,
    this.settingRatio,
    this.spkAccuracy,
  });

  final Color? bucketColor;
  final SummaryEntity? settingRatio;
  final SummaryEntity? spkAccuracy;

  @override
  Widget build(BuildContext context) {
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
          BucketHeader(
            title: 'Assembly Setting Ratio',
            bucketColor: bucketColor,
          ),
          // Setting Ratio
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
                            targetName: TargetName.settingRatio,
                            percentage: settingRatio?.lastResult ?? '0%',
                          ),
                        ],
                      ),
                      Text(
                        settingRatio?.rate ?? 'N/A',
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
                // Right Section
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: settingRatio?.result.toThousandSeparator ??
                                  '0',
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                color: AppColors.blackColor,
                                fontSize: 14,
                                letterSpacing: -0.02,
                              ),
                            ),
                            const TextSpan(
                              text: ' / ',
                              style: const TextStyle(
                                fontWeight: FontWeight.w400,
                                color: AppColors.softGreyColor,
                                fontSize: 14,
                                letterSpacing: -0.02,
                              ),
                            ),
                            TextSpan(
                              text: settingRatio?.target.toThousandSeparator ??
                                  '0',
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
                          AnimatedLinearProgressIndicator(
                            result: settingRatio?.result ?? '0',
                            target: settingRatio?.target ?? '0',
                            color: bucketColor,
                          ),
                          Text(
                            NumberUtil.calculateDays(
                              settingRatio?.result ?? '0',
                              settingRatio?.target ?? '0',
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

          // SPK Accuracy
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 10,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 3,
                  children: [
                    const Text(
                      'SPK Accuracy',
                      style: TextStyle(
                        color: AppColors.softGreyColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.02,
                      ),
                    ),
                    PercentageRateWidget(
                      targetName: TargetName.settingRatio,
                      percentage: spkAccuracy?.lastResult ?? '0%',
                    ),
                  ],
                ),
                Text(
                  spkAccuracy?.rate == '0.00%'
                      ? 'N/A'
                      : spkAccuracy?.rate ?? 'N/A',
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
        ],
      ),
    );
  }
}
