import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/utils/map_color_util.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/configs/router/app_router.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/audit_compliance_entity.dart';
import '../../domain/entities/audit_compliance_summary_entity.dart';
import '../../domain/entities/daily_audit_compliance_entity.dart';
import 'other_audit_card.dart';

class AuditComplianceOrganizationCard extends StatelessWidget {
  const AuditComplianceOrganizationCard({
    super.key,
    required this.organizationId,
    required this.auditComplianceSummary,
    required this.thresholds,
    this.errorMessage,
  });

  final String organizationId;
  final AuditComplianceSummaryEntity auditComplianceSummary;
  final List<ThresholdEntity> thresholds;
  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    final [monthlyAudit, quarterlyAudit, yearlyAudit] =
        auditComplianceSummary.otherAudits;
    final [auditEvent, majorFindings] = auditComplianceSummary.dailyAudits;
    final majorFindingsColor = thresholds.isNotEmpty
        ? MapColorUtil.instance.mapColor(
            majorFindings.achievement,
            thresholds.firstWhere(
                (e) => e.thresholdName.toLowerCase() == 'internal audit'),
          )
        : context.colors.greyKMK;

    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: context.colors.borderColor,
              width: .7,
            ),
            borderRadius: BorderRadius.circular(10),
            boxShadow: cardBoxShadow,
            color: context.colors.cardSurface,
          ),
          margin: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Organization ID Header
              Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(10),
                  ),
                  color: majorFindingsColor,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                width: double.infinity,
                child: Text(
                  organizationId,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              // Daily Card
              _DailyCard(
                organizationId: organizationId,
                dailyAudits: auditComplianceSummary.dailyAudits,
                thresholds: thresholds,
              ),
              const SizedBox(height: 10),
              // Monthly Card
              _MonthlyCard(
                itemBuilder: (context, index) =>
                    _itemBuilder(context, index, monthlyAudit),
                errorMessage: errorMessage?.toUpperCase(),
                monthlyAudit: monthlyAudit,
              ),
              const SizedBox(height: 10),
              // Quarterly Card
              _QuarterlyCard(
                itemBuilder: (context, index) =>
                    _itemBuilder(context, index, quarterlyAudit),
                errorMessage: errorMessage?.toUpperCase(),
                quarterlyAudit: quarterlyAudit,
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
        const SizedBox(height: 10),
        // Yearly Card
        _YearlyCard(
          itemBuilder: (context, index) =>
              _itemBuilder(context, index, yearlyAudit),
          errorMessage: errorMessage,
          yearlyAudit: yearlyAudit,
        ),
      ],
    );
  }

  Widget _itemBuilder(
      BuildContext context, int index, AuditComplianceEntity otherAudit) {
    final firstIndex = index * 2;
    final secondIndex = firstIndex + 1;
    final isOdd = secondIndex >= otherAudit.details.length;

    return Row(
      spacing: 20,
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => context.pushNamed(
              auditComplianceDetailRoute,
              extra: {
                'organizationId': organizationId,
                'category': otherAudit.category,
                'name': otherAudit.details[firstIndex].name,
              },
            ),
            child: OtherAuditCard(otherAudit: otherAudit.details[firstIndex]),
          ),
        ),
        Expanded(
          child: isOdd
              ? const SizedBox()
              : GestureDetector(
                  onTap: () => context.pushNamed(
                    auditComplianceDetailRoute,
                    extra: {
                      'organizationId': organizationId,
                      'category': otherAudit.category,
                      'name': otherAudit.details[secondIndex].name,
                    },
                  ),
                  child: OtherAuditCard(
                      otherAudit: otherAudit.details[secondIndex]),
                ),
        ),
      ],
    );
  }
}

class _DailyCard extends StatelessWidget {
  const _DailyCard({
    required this.dailyAudits,
    required this.organizationId,
    required this.thresholds,
  });

  final String organizationId;
  final List<DailyAuditComplianceEntity> dailyAudits;
  final List<ThresholdEntity> thresholds;

  @override
  Widget build(BuildContext context) {
    final [auditEvent, majorFindings] = dailyAudits;
    final auditEventColor = thresholds.isNotEmpty
        ? MapColorUtil.instance.mapColor(
            auditEvent.achievement,
            thresholds
                .firstWhere((e) => e.thresholdName.toLowerCase() == 'audit'),
          )
        : context.colors.greyKMK;
    final majorFindingsColor = thresholds.isNotEmpty
        ? MapColorUtil.instance.mapColor(
            majorFindings.achievement,
            thresholds.firstWhere(
                (e) => e.thresholdName.toLowerCase() == 'internal audit'),
          )
        : context.colors.greyKMK;

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: context.colors.borderColor),
        borderRadius: BorderRadius.circular(5),
        color: context.colors.cardSurfaceSoft,
      ),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 5,
            ),
            child: Text(
              'Daily',
              style: TextStyle(
                color: context.colors.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Divider(
            color: context.colors.borderColor,
            height: 1,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 8,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    'High Risk Operation',
                    style: TextStyle(
                      color: context.colors.onSurface,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      Text(
                        'Audit Event',
                        style: TextStyle(
                          color: context.colors.onSurface,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        auditEvent.achievement,
                        style: TextStyle(
                          color: auditEventColor,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        '${auditEvent.result.toThousandSeparator} / ${auditEvent.target.toThousandSeparator}',
                        style: TextStyle(
                          color: context.colors.softGreyColor,
                          fontSize: 12,
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 3,
                  child: GestureDetector(
                    onTap: () => context.pushNamed(
                      auditFindingsRoute,
                      extra: organizationId,
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Major Findings',
                          style: TextStyle(
                            color: context.colors.onSurface,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          '${int.tryParse(majorFindings.achievement) ?? 0}',
                          style: TextStyle(
                            color: majorFindingsColor,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _MonthlyCard extends StatelessWidget {
  const _MonthlyCard({
    required this.itemBuilder,
    required this.monthlyAudit,
    this.errorMessage,
  });

  final Widget Function(BuildContext, int) itemBuilder;
  final AuditComplianceEntity monthlyAudit;
  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: context.colors.borderColor),
        borderRadius: BorderRadius.circular(5),
        color: context.colors.cardSurfaceSoft,
      ),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 5,
            ),
            child: Text(
              'Monthly',
              style: TextStyle(
                color: context.colors.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Divider(
            color: context.colors.borderColor,
            height: 1,
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: errorMessage != null
                ? Text(
                    errorMessage!,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  )
                : ListView.separated(
                    itemBuilder: itemBuilder,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 15),
                    itemCount: (monthlyAudit.details.length / 2).ceil(),
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                  ),
          ),
        ],
      ),
    );
  }
}

class _QuarterlyCard extends StatelessWidget {
  const _QuarterlyCard({
    required this.itemBuilder,
    required this.quarterlyAudit,
    this.errorMessage,
  });

  final Widget Function(BuildContext, int) itemBuilder;
  final AuditComplianceEntity quarterlyAudit;
  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: context.colors.borderColor),
        borderRadius: BorderRadius.circular(5),
        color: context.colors.cardSurfaceSoft,
      ),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 5,
            ),
            child: Text(
              'Quarterly',
              style: TextStyle(
                color: context.colors.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Divider(
            color: context.colors.borderColor,
            height: 1,
          ),
          if (errorMessage != null)
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                errorMessage!.toUpperCase(),
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            )
          else
            Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: context.colors.borderColor,
                ),
                borderRadius: BorderRadius.circular(5),
              ),
              margin: const EdgeInsets.all(10),
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 5,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    quarterlyAudit.category,
                    style: TextStyle(
                      color: context.colors.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ListView.separated(
                    itemBuilder: itemBuilder,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 15),
                    itemCount: (quarterlyAudit.details.length / 2).ceil(),
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                  ),
                ],
              ),
            )
        ],
      ),
    );
  }
}

class _YearlyCard extends StatelessWidget {
  const _YearlyCard({
    required this.itemBuilder,
    required this.yearlyAudit,
    this.errorMessage,
  });

  final Widget Function(BuildContext, int) itemBuilder;
  final AuditComplianceEntity yearlyAudit;
  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: context.colors.borderColor,
          width: .7,
        ),
        borderRadius: BorderRadius.circular(10),
        boxShadow: cardBoxShadow,
        color: context.colors.cardSurfaceSoft,
      ),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 5,
            ),
            child: Text(
              'Yearly',
              style: TextStyle(
                color: context.colors.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Divider(
            color: context.colors.borderColor,
            height: 1,
          ),
          if (errorMessage != null)
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                errorMessage!.toUpperCase(),
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            )
          else
            ListView.separated(
              itemBuilder: itemBuilder,
              separatorBuilder: (context, index) => const SizedBox(height: 15),
              itemCount: (yearlyAudit.details.length / 2).ceil(),
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 14,
              ),
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
            ),
        ],
      ),
    );
  }
}
