import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../common/utils/map_color_util.dart';
import '../../../../../common/utils/number_util.dart';
import '../../../../../common/widgets/divider_widget.dart';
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
          final isUserAccessNull = authBloc.userAccess == null;
          final canAccessSettingRatio = isUserAccessNull
              ? authBloc.user.access.settingRatio
              : authBloc.userAccess!.settingRatio;
          final threshold = state.thresholds
              .firstWhere((e) => e.category.toLowerCase() == 'setting ratio');
          final settingRatio = state.summaries
              .firstWhere((e) => e.name.toLowerCase() == 'settingratio');
          final spkAccuracy = state.summaries
              .firstWhere((e) => e.name.toLowerCase() == 'spkaccuracy');

          return GestureDetector(
            onTap: !canAccessSettingRatio
                ? null
                : () => context.pushNamed(settingRatioRoute),
            child: Stack(
              children: [
                _BucketCard(
                  settingRatio: settingRatio,
                  spkAccuracy: spkAccuracy,
                  threshold: threshold,
                ),
                if (!canAccessSettingRatio) const AccessLockedWidget(),
              ],
            ),
          );
        }

        if (state is FetchDashboardSummariesMapLoaded) {
          final isUserAccessNull = authBloc.userAccess == null;
          final canAccessSettingRatio = isUserAccessNull
              ? authBloc.user.access.settingRatio
              : authBloc.userAccess!.settingRatio;
          final settingRatio = state.summaries['settingratio']!;
          final spkAccuracy = state.summaries['spkaccuracy']!;
          final threshold = state.thresholds
              .firstWhere((e) => e.category.toLowerCase() == 'setting ratio');

          return GestureDetector(
            onTap: !canAccessSettingRatio
                ? null
                : () => context.pushNamed(settingRatioRoute),
            child: Stack(
              children: [
                _BucketCard(
                  settingRatio: settingRatio,
                  spkAccuracy: spkAccuracy,
                  threshold: threshold,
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
    this.settingRatio,
    this.spkAccuracy,
    this.threshold,
  });

  final SummaryEntity? settingRatio;
  final SummaryEntity? spkAccuracy;
  final ThresholdEntity? threshold;

  @override
  Widget build(BuildContext context) {
    final isDataNull =
        settingRatio == null && spkAccuracy == null && threshold == null;
    final settingRatioColor = !isDataNull
        ? MapColorUtil.instance.mapColor(settingRatio!.rate, threshold!)
        : context.colors.greyKMK;
    final spkAccuracyColor = !isDataNull
        ? MapColorUtil.instance.mapColor(spkAccuracy!.rate, threshold!)
        : context.colors.greyKMK;

    return Container(
      decoration: BoxDecoration(
        color: context.colors.cardColor,
        border: Border.all(color: context.colors.borderColor, width: 0.8),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          // BoxShadow(
          //   offset: const Offset(0, 5),
          //   color: AppColors.greyShadow1Color.withValues(alpha: 0.2),
          //   blurRadius: 30,
          // ),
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
            bucketColor: settingRatioColor,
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
                          Text(
                            'Rate',
                            style: TextStyle(
                              color: context.colors.titleTextColor,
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
                        style: TextStyle(
                          color: settingRatioColor == context.colors.greyKMK
                              ? context.colors.resultTextColor
                              : settingRatioColor,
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
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          AnimatedLinearProgressIndicator(
                            result: settingRatio?.result ?? '0',
                            target: settingRatio?.target ?? '0',
                            color: settingRatioColor,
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
                    Text(
                      'SPK Accuracy',
                      style: TextStyle(
                        color: context.colors.titleTextColor,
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
                  style: TextStyle(
                    color: spkAccuracyColor == context.colors.greyKMK
                        ? context.colors.resultTextColor
                        : spkAccuracyColor,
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
