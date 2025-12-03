import 'package:dio/dio.dart';

import '../../../../../core/mixins/dio_handler_mixin.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../domain/entities/cost_budget_entity.dart';
import '../../../domain/entities/production_building_entity.dart';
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
import '../../models/production_building_model.dart';
import '../../models/production_by_building_model.dart';
import '../../models/production_by_organization_model.dart';
import '../../models/setting_ratio_by_building_model.dart';
import '../../models/setting_ratio_by_organization_model.dart';

abstract class ManufacturingRemoteDataSource {
  Future<ProductionByOrganizationEntity> fetchProductionByOrganization(
      GetProductionByOrganizationUseCaseParams params);
  Future<List<ProductionByBuildingEntity>> fetchProductionByBuilding(
      GetProductionByBuildingUseCaseParams params);
  Future<SettingRatioByOrganizationEntity> fetchSettingRatioByOrganization(
      GetSettingRatioByOrganizationUseCaseParams params);
  Future<List<SettingRatioByBuildingEntity>> fetchSettingRatioByBuilding(
      GetSettingRatioByBuildingUseCaseParams params);
  Future<List<CostBudgetEntity>> fetchCostBudgetByOrganization(
      GetCostBudgetByOrganizationUseCaseParams params);
  Future<List<CostBudgetEntity>> fetchCostBudgetByCategory(
      GetCostBudgetByCategoryUseCaseParams params);
}

class ManufacturingRemoteDataSourceImpl
    with DioHandlerMixin
    implements ManufacturingRemoteDataSource {
  const ManufacturingRemoteDataSourceImpl({required this.client});

  final Dio client;

  @override
  Future<ProductionByOrganizationEntity> fetchProductionByOrganization(
      GetProductionByOrganizationUseCaseParams params) async {
    return await handleDioCall<ProductionByOrganizationEntity>(() async {
      final response = await client.post(
        'production/getDataByOrg',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
        },
      );

      final data = response.data['data'] as List;

      final buildings =
          data.map((map) => ProductionBuildingModel.fromJson(map)).toList();

      return ProductionByOrganizationModel(
        organizationId: params.organizationId,
        buildings: _reorderList(buildings),
      );
    });
  }

  @override
  Future<List<ProductionByBuildingEntity>> fetchProductionByBuilding(
      GetProductionByBuildingUseCaseParams params) async {
    return await handleDioCall<List<ProductionByBuildingEntity>>(() async {
      final response = await client.post(
        'production/getDataByBuilding',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
          'building': params.building
        },
      );

      final data = response.data['data'] as List;

      return data
          .map((map) => ProductionByBuildingModel.fromJson(map))
          .toList();
    });
  }

  @override
  Future<SettingRatioByOrganizationEntity> fetchSettingRatioByOrganization(
      GetSettingRatioByOrganizationUseCaseParams params) async {
    return await handleDioCall<SettingRatioByOrganizationEntity>(() async {
      final response = await client.post(
        'settingRatio/getDataByOrg',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
        },
      );

      final data = List.from(response.data['data']);

      return SettingRatioByOrganizationModel.from(params.organizationId, data);
    });
  }

  @override
  Future<List<SettingRatioByBuildingEntity>> fetchSettingRatioByBuilding(
      GetSettingRatioByBuildingUseCaseParams params) async {
    return await handleDioCall<List<SettingRatioByBuildingEntity>>(() async {
      final response = await client.post(
        'settingRatio/getDataByBuilding',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
          'building': params.building,
        },
      );

      final data = List.from(response.data['data']);

      return data
          .map((map) => SettingRatioByBuildingModel.fromMap(map))
          .toList();
    });
  }

  @override
  Future<List<CostBudgetEntity>> fetchCostBudgetByOrganization(
      GetCostBudgetByOrganizationUseCaseParams params) async {
    return await handleDioCall<List<CostBudgetEntity>>(() async {
      final response = await client.post(
        'costing/getDataByOrg',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
        },
      );

      final data = List.from(response.data['data']);

      return CostBudgetModel.fromList(data);
    });
  }

  @override
  Future<List<CostBudgetEntity>> fetchCostBudgetByCategory(
      GetCostBudgetByCategoryUseCaseParams params) async {
    return await handleDioCall<List<CostBudgetEntity>>(() async {
      final response = await client.post(
        'costing/getDataByCategory',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
          'category': params.category,
        },
      );

      final data = List.from(response.data['data']);

      return CostBudgetModel.fromList(data);
    });
  }
}

List<ProductionBuildingEntity> _reorderList(
    List<ProductionBuildingEntity> buildings) {
  final cvsList = buildings.where((b) => b.building == 'CVS').toList();
  final otherList = buildings.where((b) => b.building != 'CVS').toList();

  return buildings
    ..clear()
    ..addAll(otherList)
    ..addAll(cvsList);
}
