import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../common/utils/map_color_util.dart';
import '../../../../../core/configs/router/app_router.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../domain/entities/summary_entity.dart';
import '../../../domain/entities/target_entity.dart';
import '../../bloc/dashboard_bloc.dart';
import '../access_locked_widget.dart';
import '../bucket_header.dart';
import '../percentage_rate_widget.dart';

class SustainabilityBucketWidget extends StatelessWidget {
  const SustainabilityBucketWidget({super.key});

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
          final canAccessSustainability = isUserAccessNull
              ? authBloc.user.access.sustainability
              : authBloc.userAccess!.sustainability;
          final sustainability = state.summaries
              .firstWhere((e) => e.name.toLowerCase() == 'sustainability');
          final threshold = state.thresholds
              .firstWhere((e) => e.category.toLowerCase() == 'sustainability');
          final bucketColor =
              MapColorUtil.instance.mapColor(sustainability.rate, threshold);

          return GestureDetector(
            onTap: !canAccessSustainability
                ? null
                : () => context.pushNamed(sustainabilityRoute),
            child: Stack(
              children: [
                _BucketCard(
                  bucketColor: bucketColor,
                  sustainability: sustainability,
                ),
                if (!canAccessSustainability) const AccessLockedWidget()
              ],
            ),
          );
        }

        if (state is FetchDashboardSummariesMapLoaded) {
          final isUserAccessNull = authBloc.userAccess == null;
          final canAccessSustainability = isUserAccessNull
              ? authBloc.user.access.sustainability
              : authBloc.userAccess!.sustainability;
          final sustainability = state.summaries['sustainability']!;
          final threshold = state.thresholds
              .firstWhere((e) => e.category.toLowerCase() == 'sustainability');
          final bucketColor =
              MapColorUtil.instance.mapColor(sustainability.rate, threshold);

          return GestureDetector(
            onTap: !canAccessSustainability
                ? null
                : () => context.pushNamed(sustainabilityRoute),
            child: Stack(
              children: [
                _BucketCard(
                  bucketColor: bucketColor,
                  sustainability: sustainability,
                ),
                if (!canAccessSustainability) const AccessLockedWidget()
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
    this.sustainability,
  });

  final Color? bucketColor;
  final SummaryEntity? sustainability;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: context.colors.borderColor,
          width: .8,
        ),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 4),
            color: context.colors.blackShadowColor.withValues(alpha: .07),
            blurRadius: 100,
          ),
        ],
        color: context.colors.cardSurfaceSoft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BucketHeader(
            title: 'Sustainability',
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
                      'Rate',
                      style: TextStyle(
                        color: context.colors.onSurfaceSoft,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.02,
                      ),
                    ),
                    PercentageRateWidget(
                      targetName: TargetName.sustainability,
                      percentage: sustainability?.lastResult ?? '0%',
                    ),
                  ],
                ),
                Text(
                  sustainability?.rate ?? 'N/A',
                  style: TextStyle(
                    color: context.isDarkMode
                        ? Colors.white
                        : bucketColor ?? context.colors.blackKMK,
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
