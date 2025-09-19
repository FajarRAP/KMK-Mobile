import 'package:dio/dio.dart';

import '../../../../core/exceptions/exceptions.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/near_miss_entity.dart';
import '../../domain/usecases/fetch_near_miss_use_case.dart';
import '../models/near_miss_model.dart';

abstract class HealthSafetyRemoteDataSources {
  Future<NearMissEntity> fetchNearMiss(FetchNearMissUseCaseParams params);
}

class HealthSafetyRemoteDataSourcesImpl
    implements HealthSafetyRemoteDataSources {
  const HealthSafetyRemoteDataSourcesImpl({required this.client});

  final Dio client;

  @override
  Future<NearMissEntity> fetchNearMiss(
      FetchNearMissUseCaseParams params) async {
    try {
      final response = await client.post(
        'hseNearmiss/getDataByOrg',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
        },
      );

      final contents = List.from(response.data['data']);

      return NearMissModel.fromJson(contents.first['summary']).toEntity();
    } on DioException catch (de) {
      throw handleDioException(de);
    } on ServerException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }
}
