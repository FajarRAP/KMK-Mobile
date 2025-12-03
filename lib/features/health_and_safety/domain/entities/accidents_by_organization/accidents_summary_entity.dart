import 'accidents_detail_entity.dart';

class AccidentsSummaryEntity {
  AccidentsSummaryEntity({
    required this.medium,
    required this.serious,
    required this.fatality,
    required this.details,
  });

  final int medium, serious, fatality;
  final List<AccidentsDetailEntity> details;
}
