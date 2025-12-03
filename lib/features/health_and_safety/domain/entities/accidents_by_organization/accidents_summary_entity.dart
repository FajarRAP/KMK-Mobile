import 'package:equatable/equatable.dart';

import 'accidents_detail_entity.dart';

class AccidentsSummaryEntity extends Equatable {
  const AccidentsSummaryEntity({
    required this.medium,
    required this.serious,
    required this.fatality,
    required this.details,
  });

  factory AccidentsSummaryEntity.empty(List<AccidentsDetailEntity> details) {
    return AccidentsSummaryEntity(
      medium: 0,
      serious: 0,
      fatality: 0,
      details: details,
    );
  }

  final int medium, serious, fatality;
  final List<AccidentsDetailEntity> details;

  @override
  List<Object?> get props => [medium, serious, fatality, details];
}
