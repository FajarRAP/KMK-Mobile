part of 'manufacturing_bloc.dart';

/// Base state for ManufacturingBloc
sealed class ManufacturingState extends Equatable {
  const ManufacturingState();

  @override
  List<Object> get props => [];
}

/// Initial state
final class ManufacturingInitial extends ManufacturingState {}

/// State for production
sealed class ProductionState extends ManufacturingState {}

/// State for assembly setting ratio
sealed class AssemblySettingRatioState extends ManufacturingState {}

/// State for cost budget
sealed class CostBudgetState extends ManufacturingState {}

final class GetProductionByOrganizationState extends ProductionState {}

final class ProductionByOrganizationLoading extends ProductionState {}

final class ProductionByOrganizationSuccess extends ProductionState {
  final List<ProductionByOrganizationEntity> productionByOrganization;
  final List<ThresholdEntity> productionThreshold;

  ProductionByOrganizationSuccess({
    required this.productionByOrganization,
    required this.productionThreshold,
  });

  @override
  List<Object> get props => [productionByOrganization, productionThreshold];
}

final class ProductionByOrganizationFailure extends ProductionState {
  final Failure failure;

  ProductionByOrganizationFailure({required this.failure});

  @override
  List<Object> get props => [failure];
}

final class GetProductionByBuildigState extends ProductionState {}

final class ProductionByBuildingLoading extends ProductionState {}

final class ProductionByBuildingSuccess extends ProductionState {
  final List<ProductionByBuildingEntity> productionByBuilding;
  final ThresholdEntity productionThreshold;

  ProductionByBuildingSuccess({
    required this.productionByBuilding,
    required this.productionThreshold,
  });

  @override
  List<Object> get props => [productionByBuilding, productionThreshold];
}

final class ProductionByBuildingFailure extends ProductionState {
  final Failure failure;

  ProductionByBuildingFailure({required this.failure});

  @override
  List<Object> get props => [failure];
}

/// -----------------------------
/// Setting Ratio By Organization
/// -----------------------------
/// Base state for get setting ratio by organization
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

/// -----------------------------
/// Setting Ratio By Building
/// -----------------------------
/// Base state for get setting ratio by building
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

/// -----------------------------
/// Token Expired
/// -----------------------------
final class TokenExpiredState extends AssemblySettingRatioState {
  @override
  List<Object> get props => [];
}
