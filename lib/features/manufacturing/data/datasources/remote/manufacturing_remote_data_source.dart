import 'dart:io';

import 'package:dio/dio.dart';

import '../../../../../core/data/models/threshold_model.dart';
import '../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../core/exceptions/exceptions.dart';
import '../../../../../core/shared/shared_methods.dart';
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
import '../../../domain/usecases/get_setting_ratio_threshold_use_case.dart';
import '../../models/cost_budget_model.dart';
import '../../models/production_building_model.dart';
import '../../models/production_by_building_model.dart';
import '../../models/production_by_organization_model.dart';
import '../../models/setting_ratio_by_building_model.dart';
import '../../models/setting_ratio_by_organization_model.dart';

abstract class ManufacturingRemoteDataSource {
  Future<ProductionByOrganizationEntity> getProductionByOrganization(
      GetProductionByOrganizationUseCaseParams params);
  Future<List<ProductionByBuildingEntity>> getProductionByBuilding(
      GetProductionByBuildingUseCaseParams params);
  Future<SettingRatioByOrganizationEntity> getSettingRatioByOrganization(
      GetSettingRatioByOrganizationUseCaseParams params);
  Future<List<SettingRatioByBuildingEntity>> getSettingRatioByBuilding(
      GetSettingRatioByBuildingUseCaseParams params);
  Future<ThresholdEntity> getSettingRatioThreshold(
      GetSettingRatioThresholdUseCaseParams params);
  Future<List<CostBudgetEntity>> getCostBudgetByOrganization(
      GetCostBudgetByOrganizationUseCaseParams params);
  Future<List<CostBudgetEntity>> getCostBudgetByCategory(
      GetCostBudgetByCategoryUseCaseParams params);
}

class ManufacturingRemoteDataSourceImpl
    implements ManufacturingRemoteDataSource {
  const ManufacturingRemoteDataSourceImpl({required Dio client})
      : _client = client;

  final Dio _client;

  @override
  Future<ProductionByOrganizationEntity> getProductionByOrganization(
      GetProductionByOrganizationUseCaseParams params) async {
    try {
      final response = await _client.post(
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
        buildings: buildings,
      );
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } on SocketException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<List<ProductionByBuildingEntity>> getProductionByBuilding(
      GetProductionByBuildingUseCaseParams params) async {
    try {
      final response = await _client.post(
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
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } on SocketException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<SettingRatioByOrganizationEntity> getSettingRatioByOrganization(
      GetSettingRatioByOrganizationUseCaseParams params) async {
    try {
      final response = await _client.post(
        'settingRatio/getDataByOrg',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
        },
      );

      final data = List.from(response.data['data']);

      return SettingRatioByOrganizationModel.from(params.organizationId, data);
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } on SocketException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<List<SettingRatioByBuildingEntity>> getSettingRatioByBuilding(
      GetSettingRatioByBuildingUseCaseParams params) async {
    try {
      final response = await _client.post(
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
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } on SocketException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<ThresholdEntity> getSettingRatioThreshold(
      GetSettingRatioThresholdUseCaseParams params) async {
    try {
      final response = await _client.post(
        'basic/threshold',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
          'category': params.category,
        },
      );

      final data = List.from(response.data['data']);

      final thresholds =
          data.map((threshold) => ThresholdModel.fromJson(threshold)).toList();

      return thresholds.first;
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } on SocketException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<List<CostBudgetEntity>> getCostBudgetByOrganization(
      GetCostBudgetByOrganizationUseCaseParams params) async {
    try {
      final response = await _client.post(
        'costing/getDataByOrg',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
        },
      );

      final data = List.from(response.data['data']);

      return CostBudgetModel.fromList(data);
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } on SocketException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<List<CostBudgetEntity>> getCostBudgetByCategory(
      GetCostBudgetByCategoryUseCaseParams params) async {
    try {
      final response = await _client.post(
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
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } on SocketException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }
}
