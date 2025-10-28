import '../../domain/entities/audit_compliance_detailed_entity.dart';

class AuditComplianceDetailedModel extends AuditComplianceDetailedEntity {
  const AuditComplianceDetailedModel({
    required super.date,
    required super.issue,
    required super.actionPlane,
    required super.category,
    required super.type,
    required super.pic,
    required super.photo,
    required super.area,
    required super.deadline,
    required super.actionStatus,
  });

  factory AuditComplianceDetailedModel.fromJson(Map<String, dynamic> json) {
    return AuditComplianceDetailedModel(
      date: json['date'],
      issue: json['issue'],
      actionPlane: json['action_plan'],
      category: json['category'],
      type: json['type'],
      pic: json['pic'],
      photo: json['photo'],
      area: json['area'],
      deadline: json['deadline'],
      actionStatus: json['action_status'],
    );
  }

  factory AuditComplianceDetailedModel.fromEntity(
      AuditComplianceDetailedEntity entity) {
    return AuditComplianceDetailedModel(
      date: entity.date,
      issue: entity.issue,
      actionPlane: entity.actionPlane,
      category: entity.category,
      type: entity.type,
      pic: entity.pic,
      photo: entity.photo,
      area: entity.area,
      deadline: entity.deadline,
      actionStatus: entity.actionStatus,
    );
  }

  AuditComplianceDetailedEntity toEntity() {
    return AuditComplianceDetailedEntity(
      date: date,
      issue: issue,
      actionPlane: actionPlane,
      category: category,
      type: type,
      pic: pic,
      photo: photo,
      area: area,
      deadline: deadline,
      actionStatus: actionStatus,
    );
  }
}
