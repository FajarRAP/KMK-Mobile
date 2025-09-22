import 'dart:developer';

import 'package:dio/dio.dart';

import '../../../../../core/configs/constants/api_endpoints.dart';
import '../../../../../core/data/models/threshold_model.dart';
import '../../../../../core/di/injections.dart';
import '../../../../../core/exceptions/exceptions.dart';
import '../../../../../core/params/params.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../models/concp_by_org/concp_by_org_model.dart';
import '../models/concp_detail/concp_detail_model.dart';
import '../models/concp_hfpa_pass_rate/concp_hfpa_pass_rate_model.dart';
import '../models/concp_qc_data_accuracy/concp_qc_data_accuracy_model.dart';

abstract class CostDefectRemoteDataSource {
  Future<List<ConcpByOrgModel>> getConcpByOrganization(
      GetDataByOrganizationParams params);
  Future<ConcpDetailModel> getConcpDetail(GetDataByOrganizationParams params);
  Future<ConcpHfpaPassRateModel> getConcpHfpaPassRate(
      GetDataByOrganizationParams params);
  Future<ConcpQcDataAccuracyModel> getConcpQcAccuracy(
      GetDataByOrganizationParams params);
  Future<List<ThresholdModel>> getConcpThresholds(ThresholdParams params);
  Future<ThresholdModel> getConcpThresholdByThresholdName(
      ThresholdParams params);
}

class CostDefectRemoteDataSourceImpl implements CostDefectRemoteDataSource {
  @override
  Future<List<ConcpByOrgModel>> getConcpByOrganization(
      GetDataByOrganizationParams params) async {
    try {
      final response = await injection<Dio>().post(
        ApiEndpoints.concpByOrganization,
        data: params.toMap(),
      );
      final data = response.data['data'] as List<dynamic>;
      return data.map((map) => ConcpByOrgModel.fromMap(map)).toList();
    } on DioException catch (de) {
      throw handleDioException(de);
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<ConcpDetailModel> getConcpDetail(
      GetDataByOrganizationParams params) async {
    try {
      final response = await injection<Dio>().post(
        ApiEndpoints.concpDetails,
        data: params.toMap(),
      );
      return ConcpDetailModel.fromMap(response.data);
    } on DioException catch (de) {
      log('response de: ${de.error}');
      throw handleDioException(de);
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<ConcpHfpaPassRateModel> getConcpHfpaPassRate(
      GetDataByOrganizationParams params) async {
    try {
      final response = await injection<Dio>().post(
        ApiEndpoints.concpHfpaPassRate,
        data: params.toMap(),
      );
      return ConcpHfpaPassRateModel.fromMap(response.data);
    } on DioException catch (de) {
      throw handleDioException(de);
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<ConcpQcDataAccuracyModel> getConcpQcAccuracy(
      GetDataByOrganizationParams params) async {
    try {
      final response = await injection<Dio>().post(
        ApiEndpoints.concpQcAccuracy,
        data: params.toMap(),
      );
      return ConcpQcDataAccuracyModel.fromMap(response.data);
    } on DioException catch (de) {
      throw handleDioException(de);
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<List<ThresholdModel>> getConcpThresholds(
      ThresholdParams params) async {
    try {
      final response = await injection<Dio>().post(
        ApiEndpoints.thresholdSettings,
        data: params.toMap(),
      );
      final data = response.data['data'] as List<dynamic>;
      final thresholds =
          data.map((map) => ThresholdModel.fromJson(map)).toList();
      return thresholds;
    } on DioException catch (de) {
      throw handleDioException(de);
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }

  @override
  Future<ThresholdModel> getConcpThresholdByThresholdName(
      ThresholdParams params) async {
    try {
      final response = await injection<Dio>().post(
        ApiEndpoints.thresholdSettings,
        data: params.toMap(),
      );
      final data = response.data['data'] as List<dynamic>;
      final thresholds =
          data.map((map) => ThresholdModel.fromJson(map)).toList();
      final selectedThreshold = thresholds
          .singleWhere((e) => e.thresholdName == params.thresholdName);
      return selectedThreshold;
    } on DioException catch (de) {
      throw handleDioException(de);
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }
}
