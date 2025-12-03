import 'package:flutter/material.dart';

import '../../../../core/configs/constants/constants.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/audit_finding_entity.dart';
import 'action_badge.dart';

class AuditFindingsCard extends StatelessWidget {
  const AuditFindingsCard({
    super.key,
    required this.auditFinding,
  });

  final AuditFindingEntity auditFinding;

  @override
  Widget build(BuildContext context) {
    final labelStyle = TextStyle(
      color: context.colors.softGreyColor,
      fontWeight: FontWeight.w600,
    );
    final valueStyle = TextStyle(
      color: context.colors.blackKMK,
      fontWeight: FontWeight.w400,
    );

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: context.colors.borderColor, width: .7),
        borderRadius: BorderRadius.circular(10),
        boxShadow: BoxShadows.cardBoxShadow,
        color: context.colors.cardSurface,
      ),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 10,
      ),
      child: Column(
        spacing: 20,
        children: [
          // Date
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Text('Date', style: labelStyle)),
              Expanded(
                child: Text(auditFinding.date.toYmdFormat, style: valueStyle),
              ),
            ],
          ),
          // Issue
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Text('Issue', style: labelStyle)),
              Expanded(
                child: Text(auditFinding.description, style: valueStyle),
              ),
            ],
          ),
          // Action plan
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Text('Action Plan', style: labelStyle)),
              Expanded(
                child: Text(auditFinding.actionPlan, style: valueStyle),
              ),
            ],
          ),
          // Area index
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Text('Area/Index', style: labelStyle)),
              Expanded(
                child: Text(auditFinding.area, style: valueStyle),
              ),
            ],
          ),
          // Deadline
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Text('Deadline', style: labelStyle)),
              Expanded(
                child:
                    Text(auditFinding.dueDate.toYmdFormat, style: valueStyle),
              ),
            ],
          ),
          // Action Status
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(child: Text('Action Status', style: labelStyle)),
              Expanded(
                child: ActionBadge(
                  text: auditFinding.status,
                  color: AppColors.greenKMK,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
