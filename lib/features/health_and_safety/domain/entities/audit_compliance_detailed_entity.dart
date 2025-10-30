import 'package:equatable/equatable.dart';

class AuditComplianceDetailedEntity extends Equatable {
  const AuditComplianceDetailedEntity({
    required this.order,
    required this.date,
    required this.description,
    required this.area,
    required this.actionPlan,
    required this.personInCharge,
    required this.dueDate,
    required this.actionStatus,
    required this.photoUrl,
    required this.category,
    required this.type,
  });

  factory AuditComplianceDetailedEntity.empty() {
    return const AuditComplianceDetailedEntity(
      order: 0,
      date: 'None',
      description: 'None',
      area: 'None',
      actionPlan: 'None',
      personInCharge: 'None',
      dueDate: 'None',
      actionStatus: 'None',
      photoUrl: 'None',
      category: 'None',
      type: 'None',
    );
  }

  final int order;
  final String date;
  final String description;
  final String area;
  final String actionPlan;
  final String personInCharge;
  final String dueDate;
  final String actionStatus;
  final String photoUrl;
  final String category;
  final String type;

  @override
  List<Object?> get props => [
        order,
        date,
        description,
        area,
        actionPlan,
        personInCharge,
        dueDate,
        actionStatus,
        photoUrl,
        category,
        type,
      ];
}
