part of 'manufacturing_bloc.dart';

sealed class ManufacturingState extends Equatable {
  const ManufacturingState();

  @override
  List<Object> get props => [];
}

final class ManufacturingInitial extends ManufacturingState {}

final class ProductionByOrganizationState extends ManufacturingState {
  const ProductionByOrganizationState();
}

final class ProductionByBuildingState extends ManufacturingState {
  const ProductionByBuildingState();
}

final class GetSettingRatioByOrganizationState extends ManufacturingState {
  const GetSettingRatioByOrganizationState();
}

final class GetSettingRatioByBuildingState extends ManufacturingState {
  const GetSettingRatioByBuildingState();
}

final class CostBudgetState extends ManufacturingState {}

final class ProductionByOrganizationLoading
    extends ProductionByOrganizationState {
  const ProductionByOrganizationLoading();
}

final class ProductionByOrganizationSuccess
    extends ProductionByOrganizationState {
  const ProductionByOrganizationSuccess({required this.datas});

  final List<(ThresholdEntity, ProductionByOrganizationEntity)> datas;

  @override
  List<Object> get props => [datas];
}

final class ProductionByOrganizationFailure
    extends ProductionByOrganizationState {
  ProductionByOrganizationFailure({required this.failure});

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

final class ProductionByBuildingLoading extends ProductionByBuildingState {
  const ProductionByBuildingLoading();
}

final class ProductionByBuildingSuccess extends ProductionByBuildingState {
  const ProductionByBuildingSuccess({required this.data});

  final (ThresholdEntity, List<ProductionByBuildingEntity>) data;

  @override
  List<Object> get props => [data];
}

final class ProductionByBuildingFailure extends ProductionByBuildingState {
  const ProductionByBuildingFailure({required this.failure});

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

final class SettingRatioByOrganizationLoading
    extends GetSettingRatioByOrganizationState {
  const SettingRatioByOrganizationLoading();
}

final class SettingRatioByOrganizationSuccess
    extends GetSettingRatioByOrganizationState {
  const SettingRatioByOrganizationSuccess({required this.datas});

  final List<(ThresholdEntity, SettingRatioByOrganizationEntity)> datas;

  @override
  List<Object> get props => [datas];
}

final class SettingRatioByOrganizationFailure
    extends GetSettingRatioByOrganizationState {
  const SettingRatioByOrganizationFailure({required this.failure});

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

final class SettingRatioByBuildingLoading
    extends GetSettingRatioByBuildingState {}

final class SettingRatioByBuildingSuccess
    extends GetSettingRatioByBuildingState {
  const SettingRatioByBuildingSuccess({required this.data});

  final (ThresholdEntity, List<SettingRatioByBuildingEntity>) data;

  @override
  List<Object> get props => [data];
}

final class SettingRatioByBuildingFailure
    extends GetSettingRatioByBuildingState {
  const SettingRatioByBuildingFailure({required this.failure});

  final Failure failure;

  @override
  List<Object> get props => [failure];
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
