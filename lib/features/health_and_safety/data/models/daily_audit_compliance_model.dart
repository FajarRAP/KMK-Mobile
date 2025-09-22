import '../../domain/entities/daily_audit_compliance_entity.dart';

class DailyAuditComplianceModel extends DailyAuditComplianceEntity {
  const DailyAuditComplianceModel({
    required super.category,
    required super.target,
    required super.result,
    required super.achievement,
  });

  factory DailyAuditComplianceModel.fromJson(Map<String, dynamic> json) {
    return DailyAuditComplianceModel(
      category: json['category'],
      target: json['target'],
      result: json['result'],
      achievement: json['achievement'],
    );
  }

  DailyAuditComplianceEntity toEntity() {
    return DailyAuditComplianceEntity(
      category: category,
      target: target,
      result: result,
      achievement: achievement,
    );
  }
}
