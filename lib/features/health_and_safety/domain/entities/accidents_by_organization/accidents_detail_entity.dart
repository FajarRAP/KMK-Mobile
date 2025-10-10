class AccidentsDetailEntity {
  AccidentsDetailEntity({
    required this.location,
    required this.medium,
    required this.serious,
    required this.fatality,
  });

  final String location;
  final int medium, serious, fatality;
}
