import 'package:dio/dio.dart';

import '../../../domain/entities/target_entity.dart';
import '../../../domain/usecases/fetch_targets_use_case.dart';
import '../../../mixins/dio_handler_mixin.dart';
import '../../../shared/shared_methods.dart';
import '../../models/target_model.dart';

abstract interface class TargetRemoteDataSource {
  Future<List<TargetEntity>> fetchTargets(FetchTargetsUseCaseParams params);
}

class TargetRemoteDataSourceImpl
    with DioHandlerMixin
    implements TargetRemoteDataSource {
  const TargetRemoteDataSourceImpl({required this.dio});

  final Dio dio;

  @override
  Future<List<TargetEntity>> fetchTargets(
      FetchTargetsUseCaseParams params) async {
    return handleDioCall<List<TargetEntity>>(() async {
      final response = await dio.post(
        'basic/target',
        data: {
          'orgId': params.organizationId,
          'startDate': params.startDate.toYmdFormat,
          'endDate': params.endDate.toYmdFormat,
        },
      );

      final datas = List.from(response.data['data']);

      return datas.map((e) => TargetModel.fromJson(e).toEntity()).toList();
    });
  }
}
