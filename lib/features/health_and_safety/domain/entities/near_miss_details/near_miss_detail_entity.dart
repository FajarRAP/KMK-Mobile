// ignore_for_file: public_member_api_docs, sort_constructors_first

class NearMissDetailEntity {
  final int no;
  final int caseId;
  final String occuredDate;
  final String caseDescription;
  final String location;
  final String type;
  final String personInvolve;
  final String status;
  final String updates;

  NearMissDetailEntity({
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
}
