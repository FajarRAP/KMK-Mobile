import 'package:equatable/equatable.dart';

import 'audit_compliance_entity.dart';
import 'daily_audit_compliance_entity.dart';

class AuditComplianceSummaryEntity extends Equatable {
  const AuditComplianceSummaryEntity({
    required this.organizationId,
    required this.dailyAudits,
    required this.otherAudits,
  });

  final String organizationId;

  /// this daily variable contains audit event and major finding
  final List<DailyAuditComplianceEntity> dailyAudits;

  /// this audits variable contains monthly, quarterly, yearly audits, except daily
  final List<AuditComplianceEntity> otherAudits;

  @override
  List<Object?> get props => [organizationId, dailyAudits, otherAudits];
}
