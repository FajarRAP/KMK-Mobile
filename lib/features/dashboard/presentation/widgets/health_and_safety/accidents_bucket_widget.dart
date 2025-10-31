import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/configs/assets/app_vectors.dart';
import '../../../../../core/configs/router/app_router.dart';
import '../../../../../core/configs/theme/app_colors.dart';
import '../../../../../core/presentation/blocs/theme/theme_bloc.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../../health_and_safety/presentation/utils/accidents_util.dart';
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

        if (state is FetchDashboardSummariesMapLoaded) {
          if (state.summaries.isEmpty || state.thresholds.isEmpty) {
            return const _BucketCard();
          }

          final isUserAccessNull = authBloc.userAccess == null;
          final canAccessAccidents = isUserAccessNull
              ? authBloc.user.access.accidents
              : authBloc.userAccess!.accidents;

          final mediumAccidents = state.summaries['mediumaccidents']!;
          final seriousAccidents = state.summaries['seriousaccidents']!;
          final fatalityAccidents = state.summaries['fatalityaccidents']!;
          // final threshold = state.thresholds.firstWhere((e) =>
          //     e.category.toLowerCase() == 'hse' &&
          //     e.thresholdName.toLowerCase() == 'accidents');

          final mediumAccidentsColor = mediumAccidents.result.toDouble > 0
              ? context.colors.yellowKMK
              : context.colors.greyKMK;
          final seriousAccidentsColor = seriousAccidents.result.toDouble > 0
              ? context.colors.redKMK
              : context.colors.greyKMK;
          final fatalityAccidentsColor = fatalityAccidents.result.toDouble > 0
              ? context.colors.redKMK
              : context.colors.greyKMK;

          final colorSummaries = [
            mediumAccidentsColor,
            seriousAccidentsColor,
            fatalityAccidentsColor
          ];

          final headerColor =
              AccidentsUtil.mapL1AccidentHeaderColor(context, colorSummaries);

          return GestureDetector(
            onTap: !canAccessAccidents
                ? null
                : () => context.pushNamed(accidentsRoute),
            child: Stack(
              children: [
                _BucketCard(
                  headerColor: headerColor,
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
    this.headerColor,
    this.mediumAccidents,
    this.seriousAccidents,
    this.fatalityAccidents,
  });

  final Color? headerColor;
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
        boxShadow: context.read<ThemeBloc>().theme == ThemeMode.light
            ? [
                BoxShadow(
                  color: AppColors.greyShadow2Color.withValues(alpha: 0.25),
                  blurRadius: 20,
                ),
              ]
            : null,
        color: context.colors.cardColor,
      ),
      child: Column(
        children: [
          BucketHeader(
            title: 'Accidents',
            bucketColor: headerColor,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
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
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
      ),
      child: Column(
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
                color: context.colors.resultTextColor,
                fontSize: 30,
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
                    color: switch (title) {
                      'Medium' => accident!.result.toDouble > 0
                          ? context.colors.yellowKMK
                          : context.colors.resultTextColor,
                      'Serious' => accident!.result.toDouble > 0
                          ? context.colors.redKMK
                          : context.colors.resultTextColor,
                      'Fatality' => accident!.result.toDouble > 0
                          ? context.colors.redKMK
                          : context.colors.resultTextColor,
                      _ => null,
                    },
                    fontSize: 30,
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
                  colorFilter: switch (title) {
                    'Medium' => ColorFilter.mode(
                        accident!.result.toDouble > 0.0
                            ? context.colors.yellowKMK
                            : context.colors.greenKMK,
                        BlendMode.srcIn,
                      ),
                    'Serious' => ColorFilter.mode(
                        accident!.result.toDouble > 0.0
                            ? context.colors.redKMK
                            : context.colors.greenKMK,
                        BlendMode.srcIn,
                      ),
                    'Fatality' => ColorFilter.mode(
                        accident!.result.toDouble > 0.0
                            ? context.colors.redKMK
                            : context.colors.greenKMK,
                        BlendMode.srcIn,
                      ),
                    _ => null
                  },
                ),
              ],
            ),
        ],
      ),
    );
  }
}
