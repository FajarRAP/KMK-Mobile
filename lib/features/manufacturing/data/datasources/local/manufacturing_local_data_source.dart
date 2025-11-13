import 'package:hive_ce/hive.dart';

import '../../../../../core/configs/constants/hive_box.dart';
import '../../../../../core/mixins/local_data_source_mixin.dart';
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

class ManufacturingLocalDataSourceImpl
    with LocalDataSourceMixin
    implements ManufacturingLocalDataSource {
  const ManufacturingLocalDataSourceImpl({required this.hive});

  final HiveInterface hive;

  @override
  Future<void> cacheProductionByOrganization(
      GetProductionByOrganizationUseCaseParams params,
      ProductionByOrganizationEntity entity) async {
    return await handleLocalDataSourceCall<void>(() async {
      final box = hive.box(HiveBox.dataBox);
      await box.put(
        'L1.PRODUCTION.${params.organizationId}',
        ProductionByOrganizationModel.fromEntity(entity),
      );
    });
  }

  @override
  Future<void> cacheProductionByBuilding(
      GetProductionByBuildingUseCaseParams params,
      List<ProductionByBuildingEntity> entities) async {
    return await handleLocalDataSourceCall<void>(() async {
      final box = hive.box(HiveBox.dataBox);
      await box.put(
        'L2.PRODUCTION.${params.organizationId}.${params.building}',
        entities.map((e) => ProductionByBuildingModel.fromEntity(e)).toList(),
      );
    });
  }

  @override
  Future<void> cacheSettingRatioByOrganization(
      GetSettingRatioByOrganizationUseCaseParams params,
      SettingRatioByOrganizationEntity entity) async {
    return await handleLocalDataSourceCall<void>(() async {
      final box = hive.box(HiveBox.dataBox);
      await box.put(
        'L1.SETTINGRATIO.${params.organizationId}',
        SettingRatioByOrganizationModel.fromEntity(entity),
      );
    });
  }

  @override
  Future<void> cacheSettingRatioByBuilding(
      GetSettingRatioByBuildingUseCaseParams params,
      List<SettingRatioByBuildingEntity> entities) async {
    return await handleLocalDataSourceCall<void>(() async {
      final box = hive.box(HiveBox.dataBox);
      await box.put(
        'L2.SETTINGRATIO.${params.organizationId}.${params.building}',
        entities.map((e) => SettingRatioByBuildingModel.fromEntity(e)).toList(),
      );
    });
  }

  @override
  Future<void> cacheCostBudgetByOrganization(
      GetCostBudgetByOrganizationUseCaseParams params,
      List<CostBudgetEntity> entities) async {
    return await handleLocalDataSourceCall<void>(() async {
      final box = hive.box(HiveBox.dataBox);
      await box.put(
        'L1.COSTBUDGET.${params.organizationId}',
        entities.map((e) => CostBudgetModel.fromEntity(e)).toList(),
      );
    });
  }

  @override
  Future<void> cacheCostBudgetByCategory(
      GetCostBudgetByCategoryUseCaseParams params,
      List<CostBudgetEntity> entities) async {
    return await handleLocalDataSourceCall<void>(() async {
      final box = hive.box(HiveBox.dataBox);
      await box.put(
        'L2.COSTBUDGET.${params.organizationId}.${params.category}',
        entities.map((e) => CostBudgetModel.fromEntity(e)).toList(),
      );
    });
  }

  @override
  Future<ProductionByOrganizationEntity> getProductionByOrganization(
      GetProductionByOrganizationUseCaseParams params) async {
    return await handleLocalDataSourceCall<ProductionByOrganizationEntity>(
        () async {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'L1.PRODUCTION.${params.organizationId}',
        defaultValue:
            ProductionByOrganizationEntity.empty(params.organizationId),
      );

      return result is ProductionByOrganizationModel
          ? result.toEntity()
          : result;
    });
  }

  @override
  Future<List<ProductionByBuildingEntity>> getProductionByBuilding(
      GetProductionByBuildingUseCaseParams params) async {
    return await handleLocalDataSourceCall<List<ProductionByBuildingEntity>>(
        () async {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'L2.PRODUCTION.${params.organizationId}.${params.building}',
        defaultValue: <ProductionByBuildingEntity>[],
      );

      return List<ProductionByBuildingModel>.from(result)
          .map((e) => e.toEntity())
          .toList();
    });
  }

  @override
  Future<SettingRatioByOrganizationEntity> getSettingRatioByOrganization(
      GetSettingRatioByOrganizationUseCaseParams params) async {
    return await handleLocalDataSourceCall<SettingRatioByOrganizationEntity>(
        () async {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'L1.SETTINGRATIO.${params.organizationId}',
        defaultValue:
            SettingRatioByOrganizationEntity.empty(params.organizationId),
      );

      return result is SettingRatioByOrganizationModel
          ? result.toEntity()
          : result;
    });
  }

  @override
  Future<List<SettingRatioByBuildingEntity>> getSettingRatioByBuilding(
      GetSettingRatioByBuildingUseCaseParams params) async {
    return await handleLocalDataSourceCall<List<SettingRatioByBuildingEntity>>(
        () async {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'L2.SETTINGRATIO.${params.organizationId}.${params.building}',
        defaultValue: <SettingRatioByBuildingEntity>[],
      );

      return List<SettingRatioByBuildingModel>.from(result)
          .map((e) => e.toEntity())
          .toList();
    });
  }

  @override
  Future<List<CostBudgetEntity>> getCostBudgetByOrganization(
      GetCostBudgetByOrganizationUseCaseParams params) async {
    return await handleLocalDataSourceCall<List<CostBudgetEntity>>(() async {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'L1.COSTBUDGET.${params.organizationId}',
        defaultValue: <CostBudgetEntity>[],
      );

      return List<CostBudgetModel>.from(result)
          .map((e) => e.toEntity())
          .toList();
    });
  }

  @override
  Future<List<CostBudgetEntity>> getCostBudgetByCategory(
      GetCostBudgetByCategoryUseCaseParams params) async {
    return await handleLocalDataSourceCall<List<CostBudgetEntity>>(() async {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'L2.COSTBUDGET.${params.organizationId}.${params.category}',
        defaultValue: <CostBudgetEntity>[],
      );

      return List<CostBudgetModel>.from(result)
          .map((e) => e.toEntity())
          .toList();
    });
  }
}
