import 'package:hive_ce/hive.dart';

import '../../../../../core/configs/constants/hive_box.dart';
import '../../../../../core/exceptions/exceptions.dart';
import '../../../domain/entities/cost_budget_entity.dart';
import '../../../domain/entities/production_by_building_entity.dart';
import '../../../domain/entities/production_by_organization_entity.dart';
import '../../../domain/entities/setting_ratio_by_building_entity.dart';
import '../../../domain/entities/setting_ratio_by_organization_entity.dart';
import '../../../domain/usecases/get_cost_budget_by_category_use_case.dart';
import '../../../domain/usecases/get_cost_budget_by_organization_use_case.dart';
import '../../../domain/usecases/get_production_by_building_use_case .dart';
import '../../../domain/usecases/get_production_by_organization_use_case.dart';
import '../../../domain/usecases/get_setting_ratio_by_building_use_case.dart';
import '../../../domain/usecases/get_setting_ratio_by_organization_use_case.dart';
import '../../models/cost_budget_model.dart';
import '../../models/production_by_building_model.dart';
import '../../models/production_by_organization_model.dart';
import '../../models/setting_ratio_by_building_model.dart';
import '../../models/setting_ratio_by_organization_model.dart';

abstract class ManufacturingLocalDataSource {
  Future<void> cacheProductionByOrganization(
      GetProductionByOrganizationUseCaseParams params,
      ProductionByOrganizationEntity entity);
  Future<void> cacheProductionByBuilding(
      GetProductionByBuildingUseCaseParams params,
      List<ProductionByBuildingEntity> entities);
  Future<void> cacheSettingRatioByOrganization(
      GetSettingRatioByOrganizationUseCaseParams params,
      SettingRatioByOrganizationEntity entity);
  Future<void> cacheSettingRatioByBuilding(
      GetSettingRatioByBuildingUseCaseParams params,
      List<SettingRatioByBuildingEntity> entities);
  Future<void> cacheCostBudgetByOrganization(
      GetCostBudgetByOrganizationUseCaseParams params,
      List<CostBudgetEntity> entities);
  Future<void> cacheCostBudgetByCategory(
      GetCostBudgetByCategoryUseCaseParams params,
      List<CostBudgetEntity> entities);

  Future<ProductionByOrganizationEntity> getProductionByOrganization(
      GetProductionByOrganizationUseCaseParams params);
  Future<List<ProductionByBuildingEntity>> getProductionByBuilding(
      GetProductionByBuildingUseCaseParams params);
  Future<SettingRatioByOrganizationEntity> getSettingRatioByOrganization(
      GetSettingRatioByOrganizationUseCaseParams params);
  Future<List<SettingRatioByBuildingEntity>> getSettingRatioByBuilding(
      GetSettingRatioByBuildingUseCaseParams params);
  Future<List<CostBudgetEntity>> getCostBudgetByOrganization(
      GetCostBudgetByOrganizationUseCaseParams params);
  Future<List<CostBudgetEntity>> getCostBudgetByCategory(
      GetCostBudgetByCategoryUseCaseParams params);
}

class ManufacturingLocalDataSourceImpl extends ManufacturingLocalDataSource {
  ManufacturingLocalDataSourceImpl({required HiveInterface hive})
      : _hive = hive;

  final HiveInterface _hive;

  @override
  Future<void> cacheProductionByOrganization(
      GetProductionByOrganizationUseCaseParams params,
      ProductionByOrganizationEntity entity) async {
    try {
      final box = _hive.box(HiveBox.dataBox);
      await box.put(
        'L1.PRODUCTION.${params.organizationId}',
        ProductionByOrganizationModel.fromEntity(entity),
      );
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<void> cacheProductionByBuilding(
      GetProductionByBuildingUseCaseParams params,
      List<ProductionByBuildingEntity> entities) async {
    try {
      final box = _hive.box(HiveBox.dataBox);
      await box.put(
        'L2.PRODUCTION.${params.organizationId}.${params.building}',
        entities.map((e) => ProductionByBuildingModel.fromEntity(e)).toList(),
      );
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<void> cacheSettingRatioByOrganization(
      GetSettingRatioByOrganizationUseCaseParams params,
      SettingRatioByOrganizationEntity entity) async {
    try {
      final box = _hive.box(HiveBox.dataBox);
      await box.put(
        'L1.SETTINGRATIO.${params.organizationId}',
        SettingRatioByOrganizationModel.fromEntity(entity),
      );
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<void> cacheSettingRatioByBuilding(
      GetSettingRatioByBuildingUseCaseParams params,
      List<SettingRatioByBuildingEntity> entities) async {
    try {
      final box = _hive.box(HiveBox.dataBox);
      await box.put(
        'L2.SETTINGRATIO.${params.organizationId}.${params.building}',
        entities.map((e) => SettingRatioByBuildingModel.fromEntity(e)).toList(),
      );
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<void> cacheCostBudgetByOrganization(
      GetCostBudgetByOrganizationUseCaseParams params,
      List<CostBudgetEntity> entities) async {
    try {
      final box = _hive.box(HiveBox.dataBox);
      await box.put(
        'L1.COSTBUDGET.${params.organizationId}',
        entities.map((e) => CostBudgetModel.fromEntity(e)).toList(),
      );
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<void> cacheCostBudgetByCategory(
      GetCostBudgetByCategoryUseCaseParams params,
      List<CostBudgetEntity> entities) async {
    try {
      final box = _hive.box(HiveBox.dataBox);
      await box.put(
        'L2.COSTBUDGET.${params.organizationId}.${params.category}',
        entities.map((e) => CostBudgetModel.fromEntity(e)).toList(),
      );
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<ProductionByOrganizationEntity> getProductionByOrganization(
      GetProductionByOrganizationUseCaseParams params) async {
    try {
      final box = _hive.box(HiveBox.dataBox);
      final result = box.get(
        'L1.PRODUCTION.${params.organizationId}',
        defaultValue: ProductionByOrganizationModel.fromEntity(
            ProductionByOrganizationEntity.empty(params.organizationId)),
      );

      return (result as ProductionByOrganizationModel).toEntity();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<List<ProductionByBuildingEntity>> getProductionByBuilding(
      GetProductionByBuildingUseCaseParams params) async {
    try {
      final box = _hive.box(HiveBox.dataBox);
      final result = box.get(
        'L2.PRODUCTION.${params.organizationId}.${params.building}',
        defaultValue: <ProductionByBuildingEntity>[],
      );

      return List<ProductionByBuildingModel>.from(result)
          .map((e) => e.toEntity())
          .toList();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<SettingRatioByOrganizationEntity> getSettingRatioByOrganization(
      GetSettingRatioByOrganizationUseCaseParams params) async {
    try {
      final box = _hive.box(HiveBox.dataBox);
      final result = box.get(
        'L1.SETTINGRATIO.${params.organizationId}',
        defaultValue: SettingRatioByOrganizationModel.fromEntity(
            SettingRatioByOrganizationEntity.empty(params.organizationId)),
      );

      return (result as SettingRatioByOrganizationModel).toEntity();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<List<SettingRatioByBuildingEntity>> getSettingRatioByBuilding(
      GetSettingRatioByBuildingUseCaseParams params) async {
    try {
      final box = _hive.box(HiveBox.dataBox);
      final result = box.get(
        'L2.SETTINGRATIO.${params.organizationId}.${params.building}',
        defaultValue: <SettingRatioByBuildingEntity>[],
      );

      return List<SettingRatioByBuildingModel>.from(result)
          .map((e) => e.toEntity())
          .toList();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<List<CostBudgetEntity>> getCostBudgetByOrganization(
      GetCostBudgetByOrganizationUseCaseParams params) async {
    try {
      final box = _hive.box(HiveBox.dataBox);
      final result = box.get(
        'L1.COSTBUDGET.${params.organizationId}',
        defaultValue: <CostBudgetEntity>[],
      );

      return List<CostBudgetModel>.from(result)
          .map((e) => e.toEntity())
          .toList();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<List<CostBudgetEntity>> getCostBudgetByCategory(
      GetCostBudgetByCategoryUseCaseParams params) async {
    try {
      final box = _hive.box(HiveBox.dataBox);
      final result = box.get(
        'L2.COSTBUDGET.${params.organizationId}.${params.category}',
        defaultValue: <CostBudgetEntity>[],
      );

      return List<CostBudgetModel>.from(result)
          .map((e) => e.toEntity())
          .toList();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }
}
