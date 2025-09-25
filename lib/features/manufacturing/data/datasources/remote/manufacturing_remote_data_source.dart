import 'package:dio/dio.dart';

import '../../../../../core/data/models/threshold_model.dart';
import '../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../core/exceptions/exceptions.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../domain/entities/setting_ratio_by_building_entity.dart';
import '../../../domain/entities/setting_ratio_by_organization_entity.dart';
import '../../../domain/usecases/get_setting_ratio_by_building_use_case.dart';
import '../../../domain/usecases/get_setting_ratio_by_organization_use_case.dart';
import '../../../domain/usecases/get_setting_ratio_threshold_use_case.dart';
import '../../models/setting_ratio_by_building_model.dart';
import '../../models/setting_ratio_by_organization_model.dart';

abstract class ManufacturingRemoteDataSource {
  Future<SettingRatioByOrganizationEntity> getSettingRatioByOrganization(
      GetSettingRatioByOrganizationUseCaseParams params);
  Future<List<SettingRatioByBuildingEntity>> getSettingRatioByBuilding(
      GetSettingRatioByBuildingUseCaseParams params);
  Future<ThresholdEntity> getSettingRatioThreshold(
      GetSettingRatioThresholdUseCaseParams params);
}

class ManufacturingRemoteDataSourceImpl
    implements ManufacturingRemoteDataSource {
  ManufacturingRemoteDataSourceImpl({required this.client});

  final Dio client;

  @override
  Future<SettingRatioByOrganizationEntity> getSettingRatioByOrganization(
      GetSettingRatioByOrganizationUseCaseParams params) async {
    try {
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
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<List<SettingRatioByBuildingEntity>> getSettingRatioByBuilding(
      GetSettingRatioByBuildingUseCaseParams params) async {
    try {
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
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<ThresholdEntity> getSettingRatioThreshold(
      GetSettingRatioThresholdUseCaseParams params) async {
    try {
      final response = await client.post(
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
          data.map((threshold) => ThresholdModel.fromMap(threshold)).toList();

      return thresholds.first;
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }
}
