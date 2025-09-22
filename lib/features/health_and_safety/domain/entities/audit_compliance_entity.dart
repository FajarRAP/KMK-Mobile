import 'audit_compliance_detail_entity.dart';

class AuditComplianceEntity {
  const AuditComplianceEntity({
    required this.category,
    required this.details,
  });

  final String category;
  final List<AuditComplianceDetailEntity> details;
}
