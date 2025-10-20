import 'package:hive_ce/hive.dart';

import '../../domain/entities/audit_finding_entity.dart';

class AuditFindingModel extends AuditFindingEntity with HiveObjectMixin {
  AuditFindingModel({
    required super.order,
    required super.description,
    required super.area,
    required super.actionPlan,
    required super.personInCharge,
    required super.status,
    required super.date,
    required super.dueDate,
  });

  factory AuditFindingModel.fromJson(Map<String, dynamic> json) {
    return AuditFindingModel(
      order: json['no'],
      description: json['description'],
      area: json['area'],
      actionPlan: json['actionPlan'],
      personInCharge: json['personInCharge'],
      status: json['status'],
      date: DateTime.parse(json['date']),
      dueDate: DateTime.parse(json['dueDate']),
    );
  }

  factory AuditFindingModel.fromEntity(AuditFindingEntity entity) {
    return AuditFindingModel(
      order: entity.order,
      description: entity.description,
      area: entity.area,
      actionPlan: entity.actionPlan,
      personInCharge: entity.personInCharge,
      status: entity.status,
      date: entity.date,
      dueDate: entity.dueDate,
    );
  }

  AuditFindingEntity toEntity() {
    return AuditFindingEntity(
      order: order,
      description: description,
      area: area,
      actionPlan: actionPlan,
      personInCharge: personInCharge,
      status: status,
      date: date,
      dueDate: dueDate,
    );
  }
}
