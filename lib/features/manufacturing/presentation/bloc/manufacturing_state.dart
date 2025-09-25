part of 'manufacturing_bloc.dart';

sealed class ManufacturingState extends Equatable {
  const ManufacturingState();

  @override
  List<Object> get props => [];
}

final class ManufacturingInitial extends ManufacturingState {}

// sealed class ProductionState extends ManufacturingState {}

sealed class AssemblySettingRatioState extends ManufacturingState {}

// sealed class CostBudgetState extends ManufacturingState {}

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

///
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

final class TokenExpiredState extends AssemblySettingRatioState {
  @override
  List<Object> get props => [];
}
