import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../../common/utils/map_color_util.dart';
import '../../../../../core/configs/assets/app_vectors.dart';
import '../../../../../core/configs/router/app_router.dart';
import '../../../../../core/configs/theme/app_colors.dart';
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
          final bucketColor =
              MapColorUtil.mapColor(context, criticalNearMiss.rate, threshold);

          return GestureDetector(
            onTap: !canAccessNearMiss
                ? null
                : () => context.pushNamed(nearMissRoute),
            child: Stack(
              children: [
                _BucketCard(
                  bucketColor: bucketColor,
                  criticalNearMiss: criticalNearMiss,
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
          final bucketColor =
              MapColorUtil.mapColor(context, criticalNearMiss.rate, threshold);

          return GestureDetector(
            onTap: !canAccessNearMiss
                ? null
                : () => context.pushNamed(nearMissRoute),
            child: Stack(
              children: [
                _BucketCard(
                  bucketColor: bucketColor,
                  criticalNearMiss: criticalNearMiss,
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
    this.bucketColor,
    this.criticalNearMiss,
  });

  final Color? bucketColor;
  final SummaryEntity? criticalNearMiss;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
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
        color: Colors.white,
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
                    const Text(
                      'Total Case',
                      style: TextStyle(
                        color: AppColors.softGreyColor,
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
                  const Text(
                    'N/A',
                    style: TextStyle(
                      color: AppColors.blackKMK,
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
                        style: const TextStyle(
                          color: AppColors.blackKMK,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.02,
                        ),
                      ),
                      SvgPicture.asset(
                        criticalNearMiss!.result.toDouble > 0.0
                            ? AppVectors.warningIcon
                            : AppVectors.done1Icon,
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
