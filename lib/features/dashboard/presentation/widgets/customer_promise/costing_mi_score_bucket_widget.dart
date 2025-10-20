import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../common/utils/map_color_util.dart';
import '../../../../../core/configs/router/app_router.dart';
import '../../../../../core/configs/theme/app_colors.dart';
import '../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../domain/entities/summary_entity.dart';
import '../../bloc/dashboard_bloc.dart';
import '../access_locked_widget.dart';
import '../bucket_header.dart';

class CostingMiScoreCardWidget extends StatelessWidget {
  const CostingMiScoreCardWidget({super.key});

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
          final canAccessMiScore = isUserAccessNull
              ? authBloc.user.access.miScore
              : authBloc.userAccess!.miScore;
          final threshold = state.thresholds
              .firstWhere((e) => e.category.toLowerCase() == 'mi score');
          final miScore = state.summaries
              .firstWhere((e) => e.name.toLowerCase() == 'miscore');

          return GestureDetector(
            onTap: !canAccessMiScore
                ? null
                : () => context.pushNamed(costingMiScoreRoute),
            child: Stack(
              children: [
                _BucketCard(
                  miScore: miScore,
                  threshold: threshold,
                ),
                if (!canAccessMiScore) const AccessLockedWidget(),
              ],
            ),
          );
        }

        if (state is FetchDashboardSummariesMapLoaded) {
          final isUserAccessNull = authBloc.userAccess == null;
          final canAccessMiScore = isUserAccessNull
              ? authBloc.user.access.miScore
              : authBloc.userAccess!.miScore;
          final miScore = state.summaries['miscore']!;
          final threshold = state.thresholds
              .firstWhere((e) => e.category.toLowerCase() == 'mi score');

          return GestureDetector(
            onTap: !canAccessMiScore
                ? null
                : () => context.pushNamed(costingMiScoreRoute),
            child: Stack(
              children: [
                _BucketCard(
                  miScore: miScore,
                  threshold: threshold,
                ),
                if (!canAccessMiScore) const AccessLockedWidget(),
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
    this.miScore,
    this.threshold,
  });

  final SummaryEntity? miScore;
  final ThresholdEntity? threshold;

  @override
  Widget build(BuildContext context) {
    final isDataNull = miScore == null && threshold == null;
    final bucketColor = !isDataNull
        ? MapColorUtil.instance.mapColor(miScore!.result, threshold!)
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
          //   offset: const Offset(0, 4),
          //   color: context.colors.blackShadowColor.withValues(alpha: 0.07),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BucketHeader(
            title: 'Costing MI Score',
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
                Text(
                  _determineMiScoreLabel(miScore?.result),
                  style: TextStyle(
                    color: context.colors.softGreyColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    letterSpacing: -0.02,
                  ),
                ),
                Text(
                  miScore?.result ?? '0',
                  style: TextStyle(
                    color: bucketColor == context.colors.greyKMK
                        ? context.colors.resultTextColor
                        : bucketColor,
                    fontSize: 42,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -2,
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

String _determineMiScoreLabel(String? result) {
  return switch (result?.toDouble ?? -1) {
    >= 95 => 'Gold 95 ~ 100',
    >= 85 => 'Silver 85 ~ 94',
    >= 70 => 'Bronze 70 ~ 84',
    >= 60 => 'Yellow 60 ~ 69',
    >= 0 => 'Red 0 ~ 59',
    _ => 'Bronze <80',
  };
}
