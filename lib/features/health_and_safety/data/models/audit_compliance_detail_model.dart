import 'package:hive_ce/hive.dart';

import '../../domain/entities/audit_compliance_detail_entity.dart';

class AuditComplianceDetailModel extends AuditComplianceDetailEntity
    with HiveObjectMixin {
  AuditComplianceDetailModel({
    required super.name,
    required super.result,
  });

  factory AuditComplianceDetailModel.fromJson(Map<String, dynamic> json) {
    return AuditComplianceDetailModel(
      name: json['name'],
      result: json['result'],
    );
  }

  factory AuditComplianceDetailModel.fromEntity(
      AuditComplianceDetailEntity entity) {
    return AuditComplianceDetailModel(
      name: entity.name,
      result: entity.result,
    );
  }

  AuditComplianceDetailEntity toEntity() {
    return AuditComplianceDetailEntity(
      name: name,
      result: result,
    );
  }
}
