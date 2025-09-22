part of 'cost_defect_bloc.dart';

sealed class CostDefectEvent extends Equatable {
  const CostDefectEvent();

  @override
  List<Object> get props => [];
}

final class GetConcpByOrg extends CostDefectEvent {
  final String startDate;
  final String endDate;

  const GetConcpByOrg({
    required this.startDate,
    required this.endDate,
  });
}

final class GetConcpDetails extends CostDefectEvent {
  final String orgId;
  final String startDate;
  final String endDate;

  const GetConcpDetails({
    required this.orgId,
    required this.startDate,
    required this.endDate,
  });
}

final class GetConcpHfpaPassRate extends CostDefectEvent {
  final String orgId;
  final String startDate;
  final String endDate;

  const GetConcpHfpaPassRate({
    required this.orgId,
    required this.startDate,
    required this.endDate,
  });
}

final class GetConcpQcDataAccuracy extends CostDefectEvent {
  final String orgId;
  final String startDate;
  final String endDate;

  const GetConcpQcDataAccuracy({
    required this.orgId,
    required this.startDate,
    required this.endDate,
  });
}
