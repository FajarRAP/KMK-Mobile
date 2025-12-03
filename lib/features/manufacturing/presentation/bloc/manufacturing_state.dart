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

final class CostBudgetByOrganizationState extends ManufacturingState {
  const CostBudgetByOrganizationState();
}

final class CostBudgetByCategoryState extends ManufacturingState {
  const CostBudgetByCategoryState();
}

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
    extends GetSettingRatioByBuildingState {
  const SettingRatioByBuildingLoading();
}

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

final class GetCostBudgetByOrganizationLoading
    extends CostBudgetByOrganizationState {
  const GetCostBudgetByOrganizationLoading();
}

final class GetCostBudgetByOrganizationSuccess
    extends CostBudgetByOrganizationState {
  const GetCostBudgetByOrganizationSuccess({required this.datas});

  final List<(ThresholdEntity, List<CostBudgetEntity>)> datas;

  @override
  List<Object> get props => [datas];
}

final class GetCostBudgetByOrganizationFailure
    extends CostBudgetByOrganizationState {
  const GetCostBudgetByOrganizationFailure({required this.failure});

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

final class GetCostBudgetByCategoryLoading extends CostBudgetByCategoryState {
  const GetCostBudgetByCategoryLoading();
}

final class GetCostBudgetByCategorySuccess extends CostBudgetByCategoryState {
  const GetCostBudgetByCategorySuccess({required this.data});

  final (ThresholdEntity, List<CostBudgetEntity>) data;

  @override
  List<Object> get props => [data];
}

final class GetCostBudgetByCategoryFailure extends CostBudgetByCategoryState {
  const GetCostBudgetByCategoryFailure({required this.failure});

  final Failure failure;

  @override
  List<Object> get props => [failure];
}
