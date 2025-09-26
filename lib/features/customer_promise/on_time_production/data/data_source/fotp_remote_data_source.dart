import 'package:dio/dio.dart';

import '../../../../../core/configs/constants/api_endpoints.dart';
import '../../../../../core/data/models/threshold_model.dart';
import '../../../../../core/di/injections.dart';
import '../../../../../core/exceptions/exceptions.dart';
import '../../../../../core/params/params.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../models/fotp_by_org_model.dart';

abstract class FotpRemoteDataSource {
  Future<List<FotpByOrgModel>> getFotpByOrg(GetDataByOrganizationParams params);
  Future<List<ThresholdModel>> getConcpThresholds(ThresholdParams params);
}

class FotpRemoteDataSourceImpl implements FotpRemoteDataSource {
  @override
  Future<List<FotpByOrgModel>> getFotpByOrg(
      GetDataByOrganizationParams params) async {
    try {
      final response = await injection<Dio>().post(
        ApiEndpoints.fotpByOrg,
        data: params.toMap(),
      );
      final data = response.data['data'] as List<dynamic>;
      return data.map((map) => FotpByOrgModel.fromMap(map)).toList();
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
}
