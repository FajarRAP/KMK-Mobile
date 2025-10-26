import 'package:equatable/equatable.dart';

class AuditComplianceDetailedEntity extends Equatable {
  const AuditComplianceDetailedEntity({
    required this.date,
    required this.issue,
    required this.actionPlane,
    required this.category,
    required this.type,
    required this.pic,
    required this.photo,
    required this.area,
    required this.deadline,
    required this.actionStatus,
  });

  factory AuditComplianceDetailedEntity.empty() {
    return const AuditComplianceDetailedEntity(
      date: 'None',
      issue: 'None',
      actionPlane: 'None',
      category: 'None',
      type: 'None',
      pic: 'None',
      photo: 'None',
      area: 'None',
      deadline: 'None',
      actionStatus: 'Done',
    );
  }

  final String date;
  final String issue;
  final String actionPlane;
  final String category;
  final String type;
  final String pic;
  final String photo;
  final String area;
  final String deadline;
  final String actionStatus;

  @override
  List<Object?> get props => [
        date,
        issue,
        actionPlane,
        category,
        type,
        pic,
        photo,
        area,
        deadline,
        actionStatus
      ];
}
