part of 'cost_defect_bloc.dart';

sealed class CostDefectState extends Equatable {
  const CostDefectState();

  @override
  List<Object> get props => [];
}

final class CostDefectInitial extends CostDefectState {}

final class CostDefectByOrgLoading extends CostDefectState {}

final class CostDefectByOrgLoaded extends CostDefectState {
  final List<ConcpByOrgEntity> k1ConcpOrg;
  final Color k1ConcpColor;
  final Color k1HfpaPassRateColor;
  final Color k1QcDataAccuracyColor;
  final List<ConcpByOrgEntity> k6ConcpOrg;
  final Color k6ConcpColor;
  final Color k6HfpaPassRateColor;
  final Color k6QcDataAccuracyColor;

  const CostDefectByOrgLoaded({
    required this.k1ConcpOrg,
    required this.k1ConcpColor,
    required this.k1HfpaPassRateColor,
    required this.k1QcDataAccuracyColor,
    required this.k6ConcpOrg,
    required this.k6ConcpColor,
    required this.k6HfpaPassRateColor,
    required this.k6QcDataAccuracyColor,
  });

  @override
  List<Object> get props => [
        k1ConcpOrg,
        k1ConcpColor,
        k1HfpaPassRateColor,
        k1QcDataAccuracyColor,
        k6ConcpOrg,
        k6ConcpColor,
        k6HfpaPassRateColor,
        k6QcDataAccuracyColor,
      ];
}

final class CostDefectByOrgFailure extends CostDefectState {
  final String message;

  const CostDefectByOrgFailure({required this.message});

  @override
  List<Object> get props => [message];
}

final class CostDefectDetailsLoading extends CostDefectState {}

final class CostDefectDetailsLoaded extends CostDefectState {
  final Map<String, dynamic> buildings;
  final ThresholdEntity threshold;

  const CostDefectDetailsLoaded({
    required this.buildings,
    required this.threshold,
  });
}

final class CostDefectDetailsFailure extends CostDefectState {
  final String message;

  const CostDefectDetailsFailure({required this.message});

  @override
  List<Object> get props => [message];
}
