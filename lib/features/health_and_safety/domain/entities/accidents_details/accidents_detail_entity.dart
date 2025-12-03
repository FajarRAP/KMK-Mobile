import 'package:equatable/equatable.dart';

class AccidentsDetailL2Entity extends Equatable {
  const AccidentsDetailL2Entity({
    required this.no,
    required this.caseId,
    required this.occuredDate,
    required this.caseDescription,
    required this.location,
    required this.type,
    required this.personInvolve,
    required this.status,
    required this.updates,
  });

  factory AccidentsDetailL2Entity.empty() {
    return const AccidentsDetailL2Entity(
      no: -1,
      caseId: '-',
      occuredDate: '-',
      caseDescription: '-',
      location: '-',
      type: '-',
      personInvolve: '-',
      status: '-',
      updates: '-',
    );
  }

  final int no;
  final String caseId;
  final String occuredDate;
  final String caseDescription;
  final String location;
  final String type;
  final String personInvolve;
  final String status;
  final String updates;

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
      ];
}
