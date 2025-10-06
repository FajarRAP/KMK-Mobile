import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/utils/map_color_util.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/configs/router/app_router.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/audit_compliance_entity.dart';
import '../../domain/entities/audit_compliance_summary_entity.dart';
import '../../domain/entities/daily_audit_compliance_entity.dart';
import '../bloc/health_safety_bloc.dart';
import 'other_audit_card.dart';

class AuditComplianceOrganizationCard extends StatelessWidget {
  const AuditComplianceOrganizationCard({
    super.key,
    required this.organizationId,
    required this.auditComplianceSummary,
  });

  final String organizationId;
  final AuditComplianceSummaryEntity auditComplianceSummary;

  @override
  Widget build(BuildContext context) {
    final [monthlyAudit, quarterlyAudit, yearlyAudit] =
        auditComplianceSummary.otherAudits;

    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColors.borderColor,
              width: .7,
            ),
            borderRadius: BorderRadius.circular(10),
            boxShadow: cardBoxShadow,
            color: Colors.white,
          ),
          margin: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Organization ID Header
              Container(
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(10),
                  ),
                  color: AppColors.greenKMK,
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
              ),
              const SizedBox(height: 10),
              // Monthly Card
              _buildMonthlyCard(monthlyAudit),
              const SizedBox(height: 10),
              // Quarterly Card
              _buildQuarterlyCard(quarterlyAudit),
              const SizedBox(height: 10),
            ],
          ),
        ),
        const SizedBox(height: 10),
        // Yearly Card
        _buildYearlyCard(yearlyAudit),
      ],
    );
  }

  Widget _buildMonthlyCard(AuditComplianceEntity monthlyAudit) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderColor),
        borderRadius: BorderRadius.circular(5),
        color: Colors.white,
      ),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 5,
            ),
            child: Text(
              'Monthly',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const Divider(
            color: AppColors.borderColor,
            height: 1,
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: ListView.separated(
              itemBuilder: (context, index) =>
                  _itemBuilder(index, monthlyAudit),
              separatorBuilder: (context, index) => const SizedBox(height: 15),
              itemCount: (monthlyAudit.details.length / 2).ceil(),
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuarterlyCard(AuditComplianceEntity quarterlyAudit) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderColor),
        borderRadius: BorderRadius.circular(5),
        color: Colors.white,
      ),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 5,
            ),
            child: Text(
              'Quarterly',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const Divider(
            color: AppColors.borderColor,
            height: 1,
          ),
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.borderColor,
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
                  style: const TextStyle(
                    color: AppColors.blackKMK,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                ListView.separated(
                  itemBuilder: (context, index) =>
                      _itemBuilder(index, quarterlyAudit),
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

  Widget _buildYearlyCard(AuditComplianceEntity yearlyAudit) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.borderColor,
          width: .7,
        ),
        borderRadius: BorderRadius.circular(10),
        boxShadow: cardBoxShadow,
        color: Colors.white,
      ),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 5,
            ),
            child: Text(
              'Yearly',
              style: TextStyle(
                color: AppColors.blackKMK,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const Divider(color: AppColors.borderColor, height: 1),
          ListView.separated(
            itemBuilder: (context, index) => _itemBuilder(index, yearlyAudit),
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

  Widget _itemBuilder(int index, AuditComplianceEntity otherAudit) {
    final firstIndex = index * 2;
    final secondIndex = firstIndex + 1;
    final isOdd = secondIndex >= otherAudit.details.length;

    return Row(
      spacing: 20,
      children: [
        Expanded(
          child: OtherAuditCard(otherAudit: otherAudit.details[firstIndex]),
        ),
        Expanded(
          child: isOdd
              ? const SizedBox()
              : OtherAuditCard(otherAudit: otherAudit.details[secondIndex]),
        ),
      ],
    );
  }
}

class _DailyCard extends StatelessWidget {
  const _DailyCard({
    required this.dailyAudits,
    required this.organizationId,
  });

  final String organizationId;
  final List<DailyAuditComplianceEntity> dailyAudits;

  @override
  Widget build(BuildContext context) {
    final [auditEvent, majorFindings] = dailyAudits;

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderColor),
        borderRadius: BorderRadius.circular(5),
        color: Colors.white,
      ),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 5,
            ),
            child: Text(
              'Daily',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const Divider(
            color: AppColors.borderColor,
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
                const Expanded(
                  flex: 2,
                  child: Text(
                    'High Risk Operation',
                    style: TextStyle(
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
                      const Text(
                        'Audit Event',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      BlocBuilder<HealthSafetyBloc, HealthSafetyState>(
                        buildWhen: (previous, current) =>
                            current is FetchAuditCompliance,
                        builder: (context, state) {
                          final bucketColor = switch (state) {
                            final FetchAuditComplianceLoaded s =>
                              MapColorUtil.mapColor(
                                auditEvent.achievement,
                                s.thresholds.firstWhere((e) =>
                                    e.thresholdName.toLowerCase() == 'audit'),
                              ),
                            _ => AppColors.greyKMK,
                          };

                          return Text(
                            auditEvent.achievement,
                            style: TextStyle(
                              color: bucketColor,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          );
                        },
                      ),
                      Text(
                        '${auditEvent.result.toThousandSeparator} / ${auditEvent.target.toThousandSeparator}',
                        style: const TextStyle(
                          color: AppColors.softGreyColor,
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
                        const Text(
                          'Major Findings',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        BlocBuilder<HealthSafetyBloc, HealthSafetyState>(
                          buildWhen: (previous, current) =>
                              current is FetchAuditCompliance,
                          builder: (context, state) {
                            final bucketColor = switch (state) {
                              final FetchAuditComplianceLoaded s =>
                                MapColorUtil.mapColor(
                                  majorFindings.achievement,
                                  s.thresholds.firstWhere((e) =>
                                      e.thresholdName.toLowerCase() ==
                                      'internal audit'),
                                ),
                              _ => AppColors.greyKMK,
                            };

                            return Text(
                              '${int.tryParse(majorFindings.achievement) ?? 0}',
                              style: TextStyle(
                                color: bucketColor,
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            );
                          },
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
