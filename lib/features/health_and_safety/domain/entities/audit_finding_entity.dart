import 'package:equatable/equatable.dart';

class AuditFindingEntity extends Equatable {
  const AuditFindingEntity({
    required this.order,
    required this.description,
    required this.area,
    required this.actionPlan,
    required this.personInCharge,
    required this.status,
    required this.date,
    required this.dueDate,
  });

  final int order;
  final String description;
  final String area;
  final String actionPlan;
  final String personInCharge;
  final String status;
  final DateTime date;
  final DateTime dueDate;

  @override
  List<Object?> get props => [
        order,
        description,
        area,
        actionPlan,
        personInCharge,
        status,
        date,
        dueDate
      ];
}
