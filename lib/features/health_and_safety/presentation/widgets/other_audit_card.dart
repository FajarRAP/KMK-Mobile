import 'package:flutter/material.dart';

import '../../../../core/shared/shared_methods.dart';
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
        border: Border.all(color: context.colors.borderColor),
        borderRadius: BorderRadius.circular(5),
        color: context.colors.cardSurface,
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
            style: TextStyle(
              color: context.colors.onSurface,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: switch (otherAudit.result.toLowerCase()) {
                'comply' => context.colors.greenKMK,
                _ => context.colors.greyKMK
              },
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
