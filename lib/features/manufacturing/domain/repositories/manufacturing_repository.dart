import 'package:dartz/dartz.dart';

import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/error/failure.dart';
import '../entities/cost_budget_entity.dart';
import '../entities/production_by_building_entity.dart';
import '../entities/production_by_organization_entity.dart';
import '../entities/setting_ratio_by_building_entity.dart';
import '../entities/setting_ratio_by_organization_entity.dart';
import '../usecases/get_cost_budget_by_category_use_case.dart';
import '../usecases/get_cost_budget_by_organization_use_case.dart';
import '../usecases/get_production_by_building_use_case .dart';
import '../usecases/get_production_by_organization_use_case.dart';
import '../usecases/get_setting_ratio_by_building_use_case.dart';
import '../usecases/get_setting_ratio_by_organization_use_case.dart';
import '../usecases/get_setting_ratio_threshold_use_case.dart';

abstract class ManufacturingRepository {
  Future<Either<Failure, ProductionByOrganizationEntity>>
      getProductionByOrganization(
          GetProductionByOrganizationUseCaseParams params);
  Future<Either<Failure, List<ProductionByBuildingEntity>>>
      getProductionByBuilding(GetProductionByBuildingUseCaseParams params);
  Future<Either<Failure, SettingRatioByOrganizationEntity>>
      getSettingRatioByOrganization(
          GetSettingRatioByOrganizationUseCaseParams params);
  Future<Either<Failure, List<SettingRatioByBuildingEntity>>>
      getSettingRatioByBuilding(GetSettingRatioByBuildingUseCaseParams params);
  Future<Either<Failure, ThresholdEntity>> getSettingRatioThreshold(
      GetSettingRatioThresholdUseCaseParams params);
  Future<Either<Failure, List<CostBudgetEntity>>> getCostBudgetByOrganization(
      GetCostBudgetByOrganizationUseCaseParams params);
  Future<Either<Failure, List<CostBudgetEntity>>> getCostBudgetByCategory(
      GetCostBudgetByCategoryUseCaseParams params);
}
