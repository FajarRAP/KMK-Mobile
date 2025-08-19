class AccidentsSummaryEntity {
  final int medium;
  final int serious;
  final int fatality;
  final List<AccidentsSummaryEntity> details;
  final String location;

  AccidentsSummaryEntity({
    required this.medium,
    required this.serious,
    required this.fatality,
    required this.details,
    required this.location,
  });
}
