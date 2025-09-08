part of 'costing_mi_score_bloc.dart';

sealed class CostingMiScoreEvent extends Equatable {
  const CostingMiScoreEvent();

  @override
  List<Object> get props => [];
}

final class GetDataMiScore extends CostingMiScoreEvent {
  final String startDate;
  final String endDate;

  const GetDataMiScore({required this.startDate, required this.endDate});
}
