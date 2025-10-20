import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../../common/utils/map_color_util.dart';
import '../../../../../core/configs/assets/app_vectors.dart';
import '../../../../../core/configs/router/app_router.dart';
import '../../../../../core/configs/theme/app_colors.dart';
import '../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../domain/entities/summary_entity.dart';
import '../../../domain/entities/target_entity.dart';
import '../../bloc/dashboard_bloc.dart';
import '../access_locked_widget.dart';
import '../bucket_header.dart';
import '../percentage_rate_widget.dart';

class NearMissBucketWidget extends StatelessWidget {
  const NearMissBucketWidget({super.key});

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
          final canAccessNearMiss = isUserAccessNull
              ? authBloc.user.access.nearmiss
              : authBloc.userAccess!.nearmiss;
          final threshold = state.thresholds.firstWhere((e) =>
              e.category.toLowerCase() == 'hse' &&
              e.thresholdName.toLowerCase() == 'nearmiss');
          final criticalNearMiss = state.summaries
              .firstWhere((e) => e.name.toLowerCase() == 'criticalnearmiss');

          return GestureDetector(
            onTap: !canAccessNearMiss
                ? null
                : () => context.pushNamed(nearMissRoute),
            child: Stack(
              children: [
                _BucketCard(
                  criticalNearMiss: criticalNearMiss,
                  threshold: threshold,
                ),
                if (!canAccessNearMiss) const AccessLockedWidget(),
              ],
            ),
          );
        }

        if (state is FetchDashboardSummariesMapLoaded) {
          final isUserAccessNull = authBloc.userAccess == null;
          final canAccessNearMiss = isUserAccessNull
              ? authBloc.user.access.nearmiss
              : authBloc.userAccess!.nearmiss;
          final criticalNearMiss = state.summaries['criticalnearmiss']!;
          final threshold = state.thresholds.firstWhere((e) =>
              e.category.toLowerCase() == 'hse' &&
              e.thresholdName.toLowerCase() == 'nearmiss');

          return GestureDetector(
            onTap: !canAccessNearMiss
                ? null
                : () => context.pushNamed(nearMissRoute),
            child: Stack(
              children: [
                _BucketCard(
                  criticalNearMiss: criticalNearMiss,
                  threshold: threshold,
                ),
                if (!canAccessNearMiss) const AccessLockedWidget(),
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
    this.criticalNearMiss,
    this.threshold,
  });

  final SummaryEntity? criticalNearMiss;
  final ThresholdEntity? threshold;

  @override
  Widget build(BuildContext context) {
    final isDataNull = criticalNearMiss == null && threshold == null;
    final bucketColor = !isDataNull
        ? MapColorUtil.instance.mapColor(criticalNearMiss!.rate, threshold!)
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
            title: 'Near Miss',
            bucketColor: bucketColor,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 10,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  spacing: 3,
                  children: [
                    Text(
                      'Total Case',
                      style: TextStyle(
                        color: context.colors.softGreyColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.02,
                      ),
                    ),
                    PercentageRateWidget(
                      targetName: TargetName.nearmiss,
                      percentage: criticalNearMiss?.lastResult ?? '0',
                    ),
                  ],
                ),
                if (criticalNearMiss == null)
                  Text(
                    'N/A',
                    style: TextStyle(
                      color: context.colors.onSurface,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.02,
                    ),
                  )
                else
                  Row(
                    spacing: 4,
                    children: [
                      Text(
                        criticalNearMiss!.result,
                        style: TextStyle(
                          color: context.colors.onSurface,
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.02,
                        ),
                      ),
                      SvgPicture.asset(
                        criticalNearMiss!.result.toDouble > 0.0
                            ? AppVectors.warningIcon
                            : AppVectors.done1Icon,
                        colorFilter: ColorFilter.mode(
                          criticalNearMiss!.result.toDouble > 0.0
                              ? context.colors.redKMK
                              : context.colors.greenKMK,
                          BlendMode.srcIn,
                        ),
                        width: 18,
                        height: 18,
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
