import 'package:equatable/equatable.dart';

import 'audit_compliance_entity.dart';
import 'daily_audit_compliance_entity.dart';

class AuditComplianceSummaryEntity extends Equatable {
  const AuditComplianceSummaryEntity({
    required this.organizationId,
    required this.dailyAudits,
    required this.otherAudits,
  });

  factory AuditComplianceSummaryEntity.empty(String organizationId) =>
      AuditComplianceSummaryEntity(
        organizationId: organizationId,
        dailyAudits: [
          DailyAuditComplianceEntity.empty(),
          DailyAuditComplianceEntity.empty(),
        ],
        otherAudits: [
          AuditComplianceEntity.empty(),
          AuditComplianceEntity.empty(),
          AuditComplianceEntity.empty(),
        ],
      );

  final String organizationId;

  /// this daily variable contains audit event and major finding
  final List<DailyAuditComplianceEntity> dailyAudits;

  /// this audits variable contains monthly, quarterly, yearly audits, except daily
  final List<AuditComplianceEntity> otherAudits;

  @override
  List<Object?> get props => [organizationId, dailyAudits, otherAudits];
}
