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

class AccidentsBucketWidget extends StatelessWidget {
  const AccidentsBucketWidget({super.key});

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
          final canAccessAccidents = isUserAccessNull
              ? authBloc.user.access.accidents
              : authBloc.userAccess!.accidents;
          final threshold = state.thresholds.firstWhere((e) =>
              e.category.toLowerCase() == 'hse' &&
              e.thresholdName.toLowerCase() == 'accidents');
          final mediumAccidents = state.summaries
              .firstWhere((e) => e.name.toLowerCase() == 'mediumaccidents');
          final seriousAccidents = state.summaries
              .firstWhere((e) => e.name.toLowerCase() == 'seriousaccidents');
          final fatalityAccidents = state.summaries
              .firstWhere((e) => e.name.toLowerCase() == 'fatalityaccidents');
          final colors = [
            MapColorUtil.instance.mapColor(mediumAccidents.result, threshold),
            MapColorUtil.instance.mapColor(seriousAccidents.result, threshold),
            MapColorUtil.instance.mapColor(fatalityAccidents.result, threshold)
          ];
          final bucketColor = colors.contains(context.colors.redKMK)
              ? context.colors.redKMK
              : colors.contains(context.colors.yellowKMK)
                  ? context.colors.yellowKMK
                  : colors.every((e) => e == context.colors.greenKMK)
                      ? context.colors.greenKMK
                      : context.colors.greyKMK;

          return GestureDetector(
            onTap: !canAccessAccidents
                ? null
                : () => context.pushNamed(accidentsRoute),
            child: Stack(
              children: [
                _BucketCard(
                  bucketColor: bucketColor,
                  mediumAccidents: mediumAccidents,
                  seriousAccidents: seriousAccidents,
                  fatalityAccidents: fatalityAccidents,
                ),
                if (!canAccessAccidents) const AccessLockedWidget()
              ],
            ),
          );
        }

        if (state is FetchDashboardSummariesMapLoaded) {
          final isUserAccessNull = authBloc.userAccess == null;
          final canAccessAccidents = isUserAccessNull
              ? authBloc.user.access.accidents
              : authBloc.userAccess!.accidents;
          final mediumAccidents = state.summaries['mediumaccidents']!;
          final seriousAccidents = state.summaries['seriousaccidents']!;
          final fatalityAccidents = state.summaries['fatalityaccidents']!;
          final threshold = state.thresholds.firstWhere((e) =>
              e.category.toLowerCase() == 'hse' &&
              e.thresholdName.toLowerCase() == 'accidents');
          final colors = [
            MapColorUtil.instance.mapColor(mediumAccidents.result, threshold),
            MapColorUtil.instance.mapColor(seriousAccidents.result, threshold),
            MapColorUtil.instance.mapColor(fatalityAccidents.result, threshold)
          ];
          final bucketColor = colors.contains(context.colors.redKMK)
              ? context.colors.redKMK
              : colors.contains(context.colors.yellowKMK)
                  ? context.colors.yellowKMK
                  : colors.every((e) => e == context.colors.greenKMK)
                      ? context.colors.greenKMK
                      : context.colors.greyKMK;

          return GestureDetector(
            onTap: !canAccessAccidents
                ? null
                : () => context.pushNamed(accidentsRoute),
            child: Stack(
              children: [
                _BucketCard(
                  bucketColor: bucketColor,
                  mediumAccidents: mediumAccidents,
                  seriousAccidents: seriousAccidents,
                  fatalityAccidents: fatalityAccidents,
                ),
                if (!canAccessAccidents) const AccessLockedWidget()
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
    this.mediumAccidents,
    this.seriousAccidents,
    this.fatalityAccidents,
  });

  final Color? bucketColor;
  final SummaryEntity? mediumAccidents;
  final SummaryEntity? seriousAccidents;
  final SummaryEntity? fatalityAccidents;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: context.colors.borderColor,
          width: 0.7,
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
        children: [
          BucketHeader(
            title: 'Accidents',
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
                _BucketItem(
                  targetName: TargetName.accidentsMedium,
                  title: 'Medium',
                  accident: mediumAccidents,
                ),
                const SizedBox(height: 10),
                Divider(
                  color: context.colors.borderColor,
                  height: 1,
                ),
                const SizedBox(height: 10),
                _BucketItem(
                  targetName: TargetName.accidentsSerious,
                  title: 'Serious',
                  accident: seriousAccidents,
                ),
                const SizedBox(height: 10),
                Divider(
                  color: context.colors.borderColor,
                  height: 1,
                ),
                const SizedBox(height: 10),
                _BucketItem(
                  targetName: TargetName.accidentsFatality,
                  title: 'Fatality',
                  accident: fatalityAccidents,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BucketItem extends StatelessWidget {
  const _BucketItem({
    this.accident,
    required this.targetName,
    required this.title,
  });

  final TargetName targetName;
  final String title;
  final SummaryEntity? accident;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          spacing: 3,
          children: [
            Text(
              title,
              style: TextStyle(
                color: context.colors.softGreyColor,
                fontSize: 12,
                fontWeight: FontWeight.w400,
                letterSpacing: -0.02,
              ),
            ),
            PercentageRateWidget(
              targetName: targetName,
              percentage: accident?.lastResult ?? '0',
            ),
          ],
        ),
        if (accident == null)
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
            spacing: 5,
            children: [
              Text(
                accident!.result,
                style: TextStyle(
                  color: context.colors.onSurface,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.02,
                ),
              ),
              SvgPicture.asset(
                accident!.result.toDouble > 0.0
                    ? AppVectors.warningIcon
                    : AppVectors.done1Icon,
                width: 18,
                height: 18,
                colorFilter: ColorFilter.mode(
                  accident!.result.toDouble > 0.0
                      ? context.colors.redKMK
                      : context.colors.greenKMK,
                  BlendMode.srcIn,
                ),
              ),
            ],
          ),
      ],
    );
  }
}
