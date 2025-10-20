import 'package:hive_ce/hive.dart';

import '../../domain/entities/audit_compliance_entity.dart';
import 'audit_compliance_detail_model.dart';

class AuditComplianceModel extends AuditComplianceEntity with HiveObjectMixin {
  AuditComplianceModel({
    required super.category,
    required super.details,
  });

  factory AuditComplianceModel.fromJson(Map<String, dynamic> json) {
    final details = List<Map<String, dynamic>>.from(json['detail']);

    return AuditComplianceModel(
      category: json['category'],
      details: details
          .map((e) => AuditComplianceDetailModel.fromJson(e).toEntity())
          .toList(),
    );
  }

  factory AuditComplianceModel.fromEntity(AuditComplianceEntity entity) {
    return AuditComplianceModel(
      category: entity.category,
      details:
          entity.details.map(AuditComplianceDetailModel.fromEntity).toList(),
    );
  }

  AuditComplianceEntity toEntity() {
    return AuditComplianceEntity(
      category: category,
      details: details,
    );
  }
}
