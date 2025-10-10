class AccidentsDetailEntity {
  AccidentsDetailEntity({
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

  final int no, caseId;
  final String occuredDate,
      caseDescription,
      location,
      type,
      personInvolve,
      status,
      updates;
}
