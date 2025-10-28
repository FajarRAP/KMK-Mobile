import 'package:equatable/equatable.dart';

class NearMissDetailsEntity extends Equatable {
  const NearMissDetailsEntity({
    required this.no,
    required this.caseId,
    required this.occuredDate,
    required this.caseDescription,
    required this.location,
    required this.type,
    required this.personInvolve,
    required this.status,
    required this.updates,
    required this.deadline,
  });

  final int no;
  final String caseId;
  final String occuredDate;
  final String caseDescription;
  final String location;
  final String type;
  final String personInvolve;
  final String status;
  final String updates;
  final String deadline;

  @override
  List<Object?> get props => [
        no,
        caseId,
        occuredDate,
        caseDescription,
        location,
        type,
        personInvolve,
        status,
        updates,
        deadline,
      ];
}
