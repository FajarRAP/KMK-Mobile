part of 'production_bloc.dart';

sealed class ProductionState extends Equatable {
  const ProductionState();

  @override
  List<Object> get props => [];
}

final class ProductionInitial extends ProductionState {}

// State for load production by organization
final class ProductionByOrganizationLoading extends ProductionState {}

final class ProductionByOrganizationSuccess extends ProductionState {
  final String orgId;
  final ProductionByOrganizationEntity production;

  const ProductionByOrganizationSuccess({
    required this.orgId,
    required this.production,
  });

  @override
  List<Object> get props => [orgId, production];
}

final class ProductionByOrganizationFailure extends ProductionState {
  final String errorMessage;

  const ProductionByOrganizationFailure({required this.errorMessage});

  @override
  List<Object> get props => [errorMessage];
}

// State for load production by building
final class ProductionByBuildingLoading extends ProductionState {}

final class ProductionByBuildingSuccess extends ProductionState {
  final ProductionByBuildingEntity production;

  const ProductionByBuildingSuccess({required this.production});

  @override
  List<Object> get props => [production];
}

final class ProductionByBuildingFailure extends ProductionState {
  final String errorMessage;

  const ProductionByBuildingFailure({required this.errorMessage});

  @override
  List<Object> get props => [errorMessage];
}
