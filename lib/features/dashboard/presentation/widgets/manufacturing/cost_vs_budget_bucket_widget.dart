import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../common/utils/map_color_util.dart';
import '../../../../../common/widgets/divider_widget.dart';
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

class CostVsBudgetBucketWidget extends StatelessWidget {
  const CostVsBudgetBucketWidget({super.key});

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
          final canAccessCostBudget = isUserAccessNull
              ? authBloc.user.access.costBudget
              : authBloc.userAccess!.costBudget;
          final costLabor = state.summaries
              .firstWhere((e) => e.name.toLowerCase() == 'costlabor');
          final costMaterial = state.summaries
              .firstWhere((e) => e.name.toLowerCase() == 'costmaterial');
          final costOverhead = state.summaries
              .firstWhere((e) => e.name.toLowerCase() == 'costoverhead');
          final threshold = state.thresholds
              .firstWhere((e) => e.category.toLowerCase() == 'cost and budget');
          final colors = [
            MapColorUtil.instance.mapColor(costLabor.rate, threshold),
            MapColorUtil.instance.mapColor(costMaterial.rate, threshold),
            MapColorUtil.instance.mapColor(costOverhead.rate, threshold)
          ];
          final bucketColor = colors.contains(context.colors.redKMK)
              ? context.colors.redKMK
              : colors.contains(context.colors.yellowKMK)
                  ? context.colors.yellowKMK
                  : colors.every((e) => e == context.colors.greenKMK)
                      ? context.colors.greenKMK
                      : context.colors.greyKMK;

          return GestureDetector(
            onTap: !canAccessCostBudget
                ? null
                : () => context.pushNamed(costBudgetRoute),
            child: Stack(
              children: [
                _BucketCard(
                  bucketColor: bucketColor,
                  costLabor: costLabor,
                  costMaterial: costMaterial,
                  costOverhead: costOverhead,
                  threshold: threshold,
                ),
                if (!canAccessCostBudget) const AccessLockedWidget()
              ],
            ),
          );
        }

        if (state is FetchDashboardSummariesMapLoaded) {
          final isUserAccessNull = authBloc.userAccess == null;
          final canAccessCostBudget = isUserAccessNull
              ? authBloc.user.access.costBudget
              : authBloc.userAccess!.costBudget;
          final costLabor = state.summaries['costlabor']!;
          final costMaterial = state.summaries['costmaterial']!;
          final costOverhead = state.summaries['costoverhead']!;
          final threshold = state.thresholds
              .firstWhere((e) => e.category.toLowerCase() == 'cost and budget');
          final colors = [
            MapColorUtil.instance.mapColor(costLabor.rate, threshold),
            MapColorUtil.instance.mapColor(costMaterial.rate, threshold),
            MapColorUtil.instance.mapColor(costOverhead.rate, threshold)
          ];
          final bucketColor = colors.contains(context.colors.redKMK)
              ? context.colors.redKMK
              : colors.contains(context.colors.yellowKMK)
                  ? context.colors.yellowKMK
                  : colors.every((e) => e == context.colors.greenKMK)
                      ? context.colors.greenKMK
                      : context.colors.greyKMK;

          return GestureDetector(
            onTap: !canAccessCostBudget
                ? null
                : () => context.pushNamed(costBudgetRoute),
            child: Stack(
              children: [
                _BucketCard(
                  bucketColor: bucketColor,
                  costLabor: costLabor,
                  costMaterial: costMaterial,
                  costOverhead: costOverhead,
                  threshold: threshold,
                ),
                if (!canAccessCostBudget) const AccessLockedWidget()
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
    this.costLabor,
    this.costMaterial,
    this.costOverhead,
    this.threshold,
  });

  final Color? bucketColor;
  final SummaryEntity? costLabor;
  final SummaryEntity? costMaterial;
  final SummaryEntity? costOverhead;
  final ThresholdEntity? threshold;

  @override
  Widget build(BuildContext context) {
    final isDataNull = costLabor == null &&
        costMaterial == null &&
        costOverhead == null &&
        threshold == null;
    final costLaborColor = !isDataNull
        ? MapColorUtil.instance.mapColor(costLabor!.rate, threshold!)
        : context.colors.greyKMK;
    final costMaterialColor = !isDataNull
        ? MapColorUtil.instance.mapColor(costMaterial!.rate, threshold!)
        : context.colors.greyKMK;
    final costOverheadColor = !isDataNull
        ? MapColorUtil.instance.mapColor(costOverhead!.rate, threshold!)
        : context.colors.greyKMK;

    return Container(
      decoration: BoxDecoration(
        color: context.colors.cardColor,
        border: Border.all(color: context.colors.borderColor, width: 0.7),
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
        children: [
          BucketHeader(
            title: 'Cost vs Budget (\$/Pr)',
            bucketColor: bucketColor,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: _BucketItem(
              targetName: TargetName.labor,
              title: 'Labor',
              summary: costLabor,
              color: costLaborColor,
            ),
          ),
          const DividerWidget(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: _BucketItem(
              targetName: TargetName.material,
              title: 'Material',
              summary: costMaterial,
              color: costMaterialColor,
            ),
          ),
          const DividerWidget(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: _BucketItem(
              targetName: TargetName.overhead,
              title: 'Overhead',
              summary: costOverhead,
              color: costOverheadColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _BucketItem extends StatelessWidget {
  const _BucketItem({
    this.summary,
    required this.targetName,
    required this.title,
    required this.color,
  });

  final TargetName targetName;
  final String title;
  final SummaryEntity? summary;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                spacing: 3,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: context.colors.titleTextColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      letterSpacing: -0.02,
                    ),
                  ),
                  PercentageRateWidget(
                    targetName: targetName,
                    percentage: summary?.lastResult ?? '0',
                  ),
                ],
              ),
              Text(
                '\$${summary?.result ?? '0.0000'}',
                style: TextStyle(
                  color: color == context.colors.greyKMK
                      ? context.colors.resultTextColor
                      : color,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.02,
                ),
              ),
              Text(
                '/ \$${summary?.target ?? '0.0000'}',
                style: const TextStyle(
                  color: AppColors.softGreyColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.02,
                ),
              ),
            ],
          ),
        ),
        Text(
          isOverBudget(summary) ? 'Over Budget' : 'On Budget',
          style: TextStyle(
            color: isOverBudget(summary)
                ? context.colors.redKMK
                : context.colors.greenKMK,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.02,
          ),
        ),
      ],
    );
  }
}
