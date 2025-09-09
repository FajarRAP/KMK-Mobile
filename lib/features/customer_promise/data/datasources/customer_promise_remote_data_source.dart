import 'package:dio/dio.dart';

import '../../../../core/exceptions/exceptions.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/first_time_through_entity.dart';
import '../../domain/usecases/fetch_first_time_through_use_case.dart';
import '../models/first_time_through_model.dart';

abstract class CustomerPromiseRemoteDataSource {
  Future<List<FirstTimeThroughEntity>> fetchFirstTimeThrough(
      FetchFirstTimeThroughUseCaseParams params);
}

class CustomerPromiseRemoteDataSourceImpl
    implements CustomerPromiseRemoteDataSource {
  const CustomerPromiseRemoteDataSourceImpl({required this.client});

  final Dio client;

  @override
  Future<List<FirstTimeThroughEntity>> fetchFirstTimeThrough(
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

      final contents = Map<String, dynamic>.from(response.data['data']);

      return contents.entries
          .map((e) => FirstTimeThroughModel.fromJson(e.value).toEntity())
          .toList();
    } on DioException catch (de) {
      throw handleDioException(de);
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }
}
