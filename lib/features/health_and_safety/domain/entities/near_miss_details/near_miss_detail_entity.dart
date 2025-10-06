import 'package:equatable/equatable.dart';

class NearMissDetailEntity extends Equatable {
  const NearMissDetailEntity({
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

  factory NearMissDetailEntity.fromMap(Map<String, dynamic> map) {
    return NearMissDetailEntity(
      no: map['no'] as int,
      caseId: map['caseId'] as int,
      occuredDate: map['occuredDate'] as String,
      caseDescription: map['caseDescription'] as String,
      location: map['location'] as String,
      type: map['type'] as String,
      personInvolve: map['personInvolve'] as String,
      status: map['status'] as String,
      updates: map['updates'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'no': no,
      'caseId': caseId,
      'occuredDate': occuredDate,
      'caseDescription': caseDescription,
      'location': location,
      'type': type,
      'personInvolve': personInvolve,
      'status': status,
      'updates': updates,
    };
  }

  final int no;
  final int caseId;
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
        updates
      ];
}
