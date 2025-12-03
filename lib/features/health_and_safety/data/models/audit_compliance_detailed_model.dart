import 'package:hive_ce/hive.dart';

import '../../domain/entities/audit_compliance_detailed_entity.dart';

class AuditComplianceDetailedModel extends AuditComplianceDetailedEntity
    with HiveObjectMixin {
  AuditComplianceDetailedModel({
    required super.order,
    required super.date,
    required super.description,
    required super.area,
    required super.actionPlan,
    required super.personInCharge,
    required super.dueDate,
    required super.actionStatus,
    required super.photoUrl,
    required super.category,
    required super.type,
  });

  factory AuditComplianceDetailedModel.fromJson(Map<String, dynamic> json) {
    return AuditComplianceDetailedModel(
      order: json['no'],
      date: json['date'],
      description: json['description'],
      area: json['area'],
      actionPlan: json['actionPlan'],
      personInCharge: json['personInCharge'],
      dueDate: json['dueDate'],
      actionStatus: json['status'],
      photoUrl: json['photo'],
      category: json['category'],
      type: json['type'],
    );
  }

  factory AuditComplianceDetailedModel.fromEntity(
      AuditComplianceDetailedEntity entity) {
    return AuditComplianceDetailedModel(
      order: entity.order,
      date: entity.date,
      description: entity.description,
      area: entity.area,
      actionPlan: entity.actionPlan,
      personInCharge: entity.personInCharge,
      dueDate: entity.dueDate,
      actionStatus: entity.actionStatus,
      photoUrl: entity.photoUrl,
      category: entity.category,
      type: entity.type,
    );
  }

  AuditComplianceDetailedEntity toEntity() {
    return AuditComplianceDetailedEntity(
      order: order,
      date: date,
      description: description,
      area: area,
      actionPlan: actionPlan,
      personInCharge: personInCharge,
      dueDate: dueDate,
      actionStatus: actionStatus,
      photoUrl: photoUrl,
      category: category,
      type: type,
    );
  }
}
