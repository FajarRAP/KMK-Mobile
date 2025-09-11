import 'package:dio/dio.dart';

import '../../../../core/exceptions/exceptions.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/first_time_through_entity.dart';
import '../../domain/usecases/fetch_first_time_through_use_case.dart';
import '../models/first_time_through_model.dart';

abstract class CustomerPromiseRemoteDataSource {
  Future<FirstTimeThroughEntity> fetchFirstTimeThrough(
      FetchFirstTimeThroughUseCaseParams params);
}

class CustomerPromiseRemoteDataSourceImpl
    implements CustomerPromiseRemoteDataSource {
  const CustomerPromiseRemoteDataSourceImpl({required this.client});

  final Dio client;

  @override
  Future<FirstTimeThroughEntity> fetchFirstTimeThrough(
      FetchFirstTimeThroughUseCaseParams params) async {
    try {
      final response = await client.post(
        'ftt/getDataByOrg',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
        },
      );

      final content = Map<String, dynamic>.from(response.data['data']);

      return FirstTimeThroughModel.fromJson(content).toEntity();
    } on DioException catch (de) {
      throw handleDioException(de);
    } on ServerException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }
}
