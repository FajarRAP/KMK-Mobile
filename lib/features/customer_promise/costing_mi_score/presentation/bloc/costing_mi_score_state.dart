part of 'costing_mi_score_bloc.dart';

sealed class CostingMiScoreState extends Equatable {
  const CostingMiScoreState();

  @override
  List<Object> get props => [];
}

final class CostingMiScoreInitial extends CostingMiScoreState {}

final class CostingMiScoreLoading extends CostingMiScoreState {}

final class CostingMiScoreSuccess extends CostingMiScoreState {
  final String bucketColor;
  final List<CostingMiScoreEntity> data;

  const CostingMiScoreSuccess({required this.bucketColor, required this.data});
}

final class CostingMiScoreFailure extends CostingMiScoreState {
  final String message;

  const CostingMiScoreFailure({required this.message});
}
