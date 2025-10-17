import 'package:hive_ce/hive.dart';

import '../../domain/entities/daily_audit_compliance_entity.dart';

class DailyAuditComplianceModel extends DailyAuditComplianceEntity
    with HiveObjectMixin {
  DailyAuditComplianceModel({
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

  factory DailyAuditComplianceModel.fromEntity(
      DailyAuditComplianceEntity entity) {
    return DailyAuditComplianceModel(
      category: entity.category,
      target: entity.target,
      result: entity.result,
      achievement: entity.achievement,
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
