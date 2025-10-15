import '../../domain/entities/audit_compliance_entity.dart';
import 'audit_compliance_detail_model.dart';

class AuditComplianceModel extends AuditComplianceEntity {
  const AuditComplianceModel({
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

  AuditComplianceEntity toEntity() {
    return AuditComplianceEntity(
      category: category,
      details: details,
    );
  }
}
