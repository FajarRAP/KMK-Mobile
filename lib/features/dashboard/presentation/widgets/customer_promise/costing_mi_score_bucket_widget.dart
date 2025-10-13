import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../common/utils/map_color_util.dart';
import '../../../../../core/configs/router/app_router.dart';
import '../../../../../core/configs/theme/app_colors.dart';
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
          final bucketColor =
              MapColorUtil.mapColor(context, miScore.rate, threshold);

          return GestureDetector(
            onTap: !canAccessMiScore
                ? null
                : () => context.pushNamed(costingMiScoreRoute),
            child: Stack(
              children: [
                _BucketCard(
                  bucketColor: bucketColor,
                  miScore: miScore,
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
          final bucketColor =
              MapColorUtil.mapColor(context, miScore.result, threshold);

          return GestureDetector(
            onTap: !canAccessMiScore
                ? null
                : () => context.pushNamed(costingMiScoreRoute),
            child: Stack(
              children: [
                _BucketCard(
                  bucketColor: bucketColor,
                  miScore: miScore,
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
    this.bucketColor,
    this.miScore,
  });

  final Color? bucketColor;
  final SummaryEntity? miScore;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderColor, width: 0.8),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 4),
            color: AppColors.blackShadowColor.withValues(alpha: 0.07),
            blurRadius: 100,
          ),
        ],
        color: Colors.white,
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
                  style: const TextStyle(
                    color: AppColors.softGreyColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    letterSpacing: -0.02,
                  ),
                ),
                Text(
                  miScore?.result ?? '0',
                  style: const TextStyle(
                    color: AppColors.blackKMK,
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
