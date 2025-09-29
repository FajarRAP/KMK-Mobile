part of 'costing_mi_score_bloc.dart';

sealed class CostingMiScoreEvent extends Equatable {
  const CostingMiScoreEvent();

  @override
  List<Object> get props => [];
}

final class GetDataMiScoreEvent extends CostingMiScoreEvent {
  final String organizationId;
  final String startDate;
  final String endDate;
  final UserEntity user;

  const GetDataMiScoreEvent({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
    required this.user,
  });
}
