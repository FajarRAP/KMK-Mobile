import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:go_router/go_router.dart';

import '../../../../../common/utils/map_color_util.dart';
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

class AuditComplianceBucketWidget extends StatelessWidget {
  const AuditComplianceBucketWidget({super.key});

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
          final canAccessCompliance = isUserAccessNull
              ? authBloc.user.access.compliance
              : authBloc.userAccess!.compliance;
          final threshold = state.thresholds.firstWhere((e) =>
              e.category.toLowerCase() == 'compliance' &&
              e.thresholdName.toLowerCase() == 'audit');
          final auditCompliance = state.summaries
              .firstWhere((e) => e.name.toLowerCase() == 'auditcompliance');
          final selfAssesment = state.summaries
              .firstWhere((e) => e.name.toLowerCase() == 'selfassesment');
          final majorFinding = state.summaries
              .firstWhere((e) => e.name.toLowerCase() == 'majorfinding');

          return GestureDetector(
            onTap: !canAccessCompliance
                ? null
                : () => context.pushNamed(auditComplianceRoute),
            child: Stack(
              children: [
                _BucketCard(
                  auditCompliance: auditCompliance,
                  selfAssessment: selfAssesment,
                  majorFindings: majorFinding,
                  threshold: threshold,
                ),
                if (!canAccessCompliance) const AccessLockedWidget()
              ],
            ),
          );
        }

        if (state is FetchDashboardSummariesMapLoaded) {
          final isUserAccessNull = authBloc.userAccess == null;
          final canAccessCompliance = isUserAccessNull
              ? authBloc.user.access.compliance
              : authBloc.userAccess!.compliance;
          final auditCompliance = state.summaries['auditcompliance']!;
          final selfAssesment = state.summaries['selfassesment']!;
          final majorFinding = state.summaries['majorfinding']!;
          final threshold = state.thresholds.firstWhere((e) =>
              e.category.toLowerCase() == 'compliance' &&
              e.thresholdName.toLowerCase() == 'audit');

          return GestureDetector(
            onTap: !canAccessCompliance
                ? null
                : () => context.pushNamed(auditComplianceRoute),
            child: Stack(
              children: [
                _BucketCard(
                  auditCompliance: auditCompliance,
                  selfAssessment: selfAssesment,
                  majorFindings: majorFinding,
                  threshold: threshold,
                ),
                if (!canAccessCompliance) const AccessLockedWidget()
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
    this.auditCompliance,
    this.selfAssessment,
    this.majorFindings,
    this.threshold,
  });

  final SummaryEntity? auditCompliance;
  final SummaryEntity? selfAssessment;
  final SummaryEntity? majorFindings;
  final ThresholdEntity? threshold;

  @override
  Widget build(BuildContext context) {
    final isDataNull = auditCompliance == null &&
        selfAssessment == null &&
        majorFindings == null &&
        threshold == null;
    final bucketColor = !isDataNull
        ? MapColorUtil.instance.mapColor(auditCompliance!.rate, threshold!)
        : context.colors.greyKMK;

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: context.colors.borderColor, width: .8),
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
            bucketColor: bucketColor,
            title: 'Audit Compliance',
          ),
          // Audit Comply
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 10,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      spacing: 3,
                      children: [
                        Text(
                          'Audit Comply',
                          style: TextStyle(
                            color: context.colors.softGreyColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            letterSpacing: -0.02,
                          ),
                        ),
                        PercentageRateWidget(
                          targetName: TargetName.auditComply,
                          percentage: auditCompliance?.lastResult ?? '0%',
                        ),
                      ],
                    ),
                    Text(
                      auditCompliance?.rate ?? 'N/A',
                      style: TextStyle(
                        color: context.colors.onSurface,
                        fontSize: 36,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.02,
                      ),
                    ),
                  ],
                ),
                Flexible(
                  child: RatingBar.builder(
                    onRatingUpdate: (value) {},
                    itemBuilder: (context, index) => Icon(
                      Icons.star_rounded,
                      color: context.colors.yellowKMK,
                    ),
                    allowHalfRating: false,
                    ignoreGestures: true,
                    initialRating:
                        _calculateRating(auditCompliance?.rate ?? '0%'),
                    itemCount: 5,
                    itemSize: 30,
                    minRating: 0,
                    maxRating: 5,
                    unratedColor: context.colors.linearProgressBgColor,
                  ),
                ),
              ],
            ),
          ),
          Divider(
            color: context.colors.borderColor,
            height: 1,
          ),
          // Self Assessment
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
                      'Self Assesment',
                      style: TextStyle(
                        color: context.colors.softGreyColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.02,
                      ),
                    ),
                    PercentageRateWidget(
                      targetName: TargetName.selfAssesment,
                      percentage: selfAssessment?.lastResult ?? '0%',
                    ),
                  ],
                ),
                Text(
                  selfAssessment?.rate ?? 'N/A',
                  style: TextStyle(
                    color: context.colors.onSurface,
                    fontSize: 36,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.02,
                  ),
                ),
              ],
            ),
          ),
          Divider(
            color: context.colors.borderColor,
            height: 1,
          ),
          // Major Findings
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
                      'Major Findings',
                      style: TextStyle(
                        color: context.colors.softGreyColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.02,
                      ),
                    ),
                    PercentageRateWidget(
                      targetName: TargetName.majorFindings,
                      percentage: majorFindings?.lastResult ?? '0%',
                    ),
                  ],
                ),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: majorFindings?.result ?? '0',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w700,
                          color: (majorFindings?.result.toDouble ?? -1) == 0
                              ? context.colors.greenKMK
                              : context.colors.blackKMK,
                          fontSize: 36,
                          letterSpacing: -0.03,
                        ),
                      ),
                      TextSpan(
                        text: ' / ${majorFindings?.target ?? 0}',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          color: context.colors.softGreyColor,
                          fontSize: 18,
                          letterSpacing: -0.04,
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

double _calculateRating(String rateStr) {
  final rateValue = rateStr.removePercentToDouble;
  final rating = (rateValue / 100) * 5;
  return rating.floorToDouble();
}
