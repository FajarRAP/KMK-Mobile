import 'dart:io';

import 'package:dio/dio.dart';

import '../../../domain/entities/threshold_entity.dart';
import '../../../domain/usecases/get_threshold_by_category_use_case.dart';
import '../../../exceptions/exceptions.dart';
import '../../../shared/shared_methods.dart';
import '../../models/threshold_model.dart';

abstract class ThresholdRemoteDataSource {
  Future<List<ThresholdEntity>> getThresholdByCategory(
      GetThresholdByCategoryUseCaseParams params);
}

class ThresholdRemoteDataSourceImpl implements ThresholdRemoteDataSource {
  ThresholdRemoteDataSourceImpl({required Dio client}) : _client = client;

  final Dio _client;

  @override
  Future<List<ThresholdEntity>> getThresholdByCategory(
      GetThresholdByCategoryUseCaseParams params) async {
    try {
      final response = await _client.post(
        'basic/threshold',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
          'category': params.category,
          'dataType': params.dataType,
        },
      );

      final data = List.from(response.data['data']);

      return ThresholdModel.fromJsonList(data);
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
