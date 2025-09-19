import '../../domain/entities/audit_compliance_detail_entity.dart';

class AuditComplianceDetailModel extends AuditComplianceDetailEntity {
  const AuditComplianceDetailModel({
    required super.name,
    required super.result,
  });

  factory AuditComplianceDetailModel.fromJson(Map<String, dynamic> json) {
    return AuditComplianceDetailModel(
      name: json['name'],
      result: json['result'],
    );
  }

  AuditComplianceDetailEntity toEntity() {
    return AuditComplianceDetailEntity(
      name: name,
      result: result,
    );
  }
}
