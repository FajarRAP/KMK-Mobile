part of 'production_bloc.dart';

sealed class ProductionEvent extends Equatable {
  const ProductionEvent();

  @override
  List<Object> get props => [];
}

final class ProductionByOrganizationFetched extends ProductionEvent {
  final String startDate;
  final String endDate;
  final UserEntity userEntity;

  const ProductionByOrganizationFetched({
    required this.startDate,
    required this.endDate,
    required this.userEntity,
  });

  @override
  List<Object> get props => [startDate, endDate];
}

final class ProductionByBuildingFetched extends ProductionEvent {
  final String orgId;
  final String building;
  final String startDate;
  final String endDate;

  const ProductionByBuildingFetched({
    required this.orgId,
    required this.building,
    required this.startDate,
    required this.endDate,
  });

  @override
  List<Object> get props => [orgId, building, startDate, endDate];
}
