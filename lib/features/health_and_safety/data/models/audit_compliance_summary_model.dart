import '../../domain/entities/audit_compliance_entity.dart';
import '../../domain/entities/audit_compliance_summary_entity.dart';
import '../../domain/entities/daily_audit_compliance_entity.dart';
import 'audit_compliance_model.dart';
import 'daily_audit_compliance_model.dart';

class AuditComplianceSummaryModel extends AuditComplianceSummaryEntity {
  const AuditComplianceSummaryModel({
    required super.organizationId,
    required super.dailyAudits,
    required super.otherAudits,
  });

  factory AuditComplianceSummaryModel.fromJson(
      String organizationId, Map<String, dynamic> json) {
    final dailyAudits = <DailyAuditComplianceEntity>[];
    final otherAudits = <AuditComplianceEntity>[];
    final otherKeys = ['monthly', 'quarterly', 'yearly'];

    if (json['daily'] is List) {
      final result = List.from(json['daily'])
          .map((item) => DailyAuditComplianceModel.fromJson(item).toEntity())
          .toList();
      dailyAudits.addAll(result);
    } else {
      dailyAudits.clear();
    }

    for (final key in otherKeys) {
      if (json[key] is Map<String, dynamic>) {
        final innerMap = json[key] as Map<String, dynamic>;

        if (innerMap.isEmpty) continue;

        final auditData = innerMap.values.first;
        otherAudits.add(AuditComplianceModel.fromJson(auditData).toEntity());
      }
    }

    return AuditComplianceSummaryModel(
      organizationId: organizationId,
      dailyAudits: dailyAudits,
      otherAudits: otherAudits,
    );
  }

  AuditComplianceSummaryEntity toEntity() {
    return AuditComplianceSummaryEntity(
      organizationId: organizationId,
      dailyAudits: dailyAudits,
      otherAudits: otherAudits,
    );
  }
}
