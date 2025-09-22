import 'package:flutter/material.dart';

import '../../../../core/configs/theme/app_colors.dart';
import '../../domain/entities/audit_compliance_detail_entity.dart';

class OtherAuditCard extends StatelessWidget {
  const OtherAuditCard({
    super.key,
    required this.otherAudit,
  });

  final AuditComplianceDetailEntity otherAudit;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderColor),
        borderRadius: BorderRadius.circular(5),
        color: AppColors.greyF2F5F6,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 8,
      ),
      child: Column(
        spacing: 5,
        children: [
          Text(
            otherAudit.name,
            style: const TextStyle(
              color: AppColors.blackKMK,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: _determineBgColor(otherAudit.result),
            ),
            width: double.infinity,
            child: Text(
              otherAudit.result,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Color _determineBgColor(String text) {
  switch (text.toLowerCase()) {
    case 'comply':
      return AppColors.greenKMK;
    default:
      return AppColors.neutral700KMKColor;
  }
}
