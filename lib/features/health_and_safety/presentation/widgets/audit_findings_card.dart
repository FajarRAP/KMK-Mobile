import 'package:flutter/material.dart';

import '../../../../core/configs/constants/constants.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/audit_finding_entity.dart';

class AuditFindingsCard extends StatelessWidget {
  const AuditFindingsCard({
    super.key,
    required this.auditFinding,
  });

  final AuditFindingEntity auditFinding;

  @override
  Widget build(BuildContext context) {
    const labelStyle = TextStyle(
      color: AppColors.softGreyColor,
      fontWeight: FontWeight.w600,
    );
    const valueStyle = TextStyle(
      color: AppColors.blackKMK,
      fontWeight: FontWeight.w400,
    );

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderColor, width: .7),
        borderRadius: BorderRadius.circular(10),
        boxShadow: cardBoxShadow,
        color: Colors.white,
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
              const Expanded(child: Text('Date', style: labelStyle)),
              Expanded(
                child: Text(auditFinding.date.toYmdFormat, style: valueStyle),
              ),
            ],
          ),
          // Issue
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(child: Text('Issue', style: labelStyle)),
              Expanded(
                child: Text(auditFinding.description, style: valueStyle),
              ),
            ],
          ),
          // Action plan
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(child: Text('Action Plan', style: labelStyle)),
              Expanded(
                child: Text(auditFinding.actionPlan, style: valueStyle),
              ),
            ],
          ),
          // Area index
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(child: Text('Area/Index', style: labelStyle)),
              Expanded(
                child: Text(auditFinding.area, style: valueStyle),
              ),
            ],
          ),
          // Deadline
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(child: Text('Deadline', style: labelStyle)),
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
              const Expanded(child: Text('Action Status', style: labelStyle)),
              Expanded(
                child: _ActionBadge(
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

class _ActionBadge extends StatelessWidget {
  const _ActionBadge({
    required this.text,
    required this.color,
  });

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(8),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
