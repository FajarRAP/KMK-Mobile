part of 'manufacturing_bloc.dart';

sealed class ManufacturingState extends Equatable {
  const ManufacturingState();

  @override
  List<Object> get props => [];
}

final class ManufacturingInitial extends ManufacturingState {}

final class ProductionState extends ManufacturingState {}

final class ProductionByBuildingState extends ManufacturingState {}

final class AssemblySettingRatioState extends ManufacturingState {}

final class CostBudgetState extends ManufacturingState {}

// final class GetProductionByOrganizationState extends ProductionState {}

final class ProductionByOrganizationLoading extends ProductionState {}

final class ProductionByOrganizationSuccess extends ProductionState {
  ProductionByOrganizationSuccess({
    required this.productionByOrganization,
    required this.productionThreshold,
  });

  final List<ProductionByOrganizationEntity> productionByOrganization;
  final List<ThresholdEntity> productionThreshold;

  @override
  List<Object> get props => [productionByOrganization, productionThreshold];
}

final class ProductionByOrganizationFailure extends ProductionState {
  ProductionByOrganizationFailure({required this.failure});

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

final class ProductionByBuildingLoading extends ProductionByBuildingState {}

final class ProductionByBuildingSuccess extends ProductionByBuildingState {
  ProductionByBuildingSuccess({
    required this.productionByBuilding,
    required this.productionThreshold,
  });

  final List<ProductionByBuildingEntity> productionByBuilding;
  final ThresholdEntity productionThreshold;

  @override
  List<Object> get props => [productionByBuilding, productionThreshold];
}

final class ProductionByBuildingFailure extends ProductionByBuildingState {
  ProductionByBuildingFailure({required this.failure});

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

final class GetSettingRatioByOrganizationState
    extends AssemblySettingRatioState {}

final class SettingRatioByOrganizationLoading
    extends GetSettingRatioByOrganizationState {}

final class SettingRatioByOrganizationLoaded
    extends GetSettingRatioByOrganizationState {
  SettingRatioByOrganizationLoaded({
    required this.settingRatioByOrganizations,
    required this.settingRatioThresholds,
  });

  final List<SettingRatioByOrganizationEntity> settingRatioByOrganizations;
  final List<ThresholdEntity> settingRatioThresholds;

  @override
  List<Object> get props =>
      [settingRatioByOrganizations, settingRatioThresholds];
}

final class SettingRatioByOrganizationFailure
    extends GetSettingRatioByOrganizationState {
  SettingRatioByOrganizationFailure({required this.errorMessage});

  final String errorMessage;

  @override
  List<Object> get props => [errorMessage];
}

final class GetSettingRatioByBuildingState extends AssemblySettingRatioState {}

final class SettingRatioByBuildingLoading
    extends GetSettingRatioByBuildingState {}

final class SettingRatioByBuildingLoaded
    extends GetSettingRatioByBuildingState {
  SettingRatioByBuildingLoaded({
    required this.settingRatioByBuildings,
    required this.settingRatioThreshold,
  });

  final List<SettingRatioByBuildingEntity> settingRatioByBuildings;
  final ThresholdEntity settingRatioThreshold;

  @override
  List<Object> get props => [settingRatioByBuildings, settingRatioThreshold];
}

final class SettingRatioByBuildingFailure
    extends GetSettingRatioByBuildingState {
  SettingRatioByBuildingFailure({required this.errorMessage});

  final String errorMessage;

  @override
  List<Object> get props => [errorMessage];
}

final class GetCostBudgetByOrganizationLoading extends CostBudgetState {}

final class GetCostBudgetByOrganizationSuccess extends CostBudgetState {
  GetCostBudgetByOrganizationSuccess({
    required this.allCostBudgets,
    required this.allThresholds,
  });

  final Map<String, List<CostBudgetEntity>> allCostBudgets;
  final Map<String, ThresholdEntity> allThresholds;
}

final class GetCostBudgetByOrganizationFailure extends CostBudgetState {
  GetCostBudgetByOrganizationFailure({
    required this.failure,
  });

  final Failure failure;
}

final class GetCostBudgetByCategoryLoading extends CostBudgetState {}

final class GetCostBudgetByCategorySuccess extends CostBudgetState {
  GetCostBudgetByCategorySuccess({
    required this.costBudgets,
    required this.threshold,
  });

  final List<CostBudgetEntity> costBudgets;
  final ThresholdEntity threshold;
}

final class GetCostBudgetByCategoryFailure extends CostBudgetState {
  GetCostBudgetByCategoryFailure({required this.failure});

  final Failure failure;
}
