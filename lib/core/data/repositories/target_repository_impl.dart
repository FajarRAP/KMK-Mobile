import 'package:dartz/dartz.dart';

import '../../domain/entities/target_entity.dart';
import '../../domain/repositories/target_repository.dart';
import '../../domain/usecases/fetch_targets_use_case.dart';
import '../../error/failure.dart';
import '../../mixins/repository_handler_mixin.dart';
import '../../services/network_info_service.dart';
import '../datasources/local/target_local_data_source.dart';
import '../datasources/remote/target_remote_data_source.dart';

class TargetRepositoryImpl
    with RepositoryHandlerMixin
    implements TargetRepository {
  const TargetRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
    required this.networkInfoService,
  });

  final TargetLocalDataSource localDataSource;
  final TargetRemoteDataSource remoteDataSource;
  final NetworkInfoService networkInfoService;

  @override
  Future<Either<Failure, List<TargetEntity>>> fetchTargets(
      FetchTargetsUseCaseParams params) async {
    return await handleRepositoryCall<List<TargetEntity>>(() async {
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result = await remoteDataSource.fetchTargets(params);
        await localDataSource.cacheTargets(params, result);

        return result;
      } else {
        final result = await localDataSource.getTargets(params);

        return result;
      }
    });
  }
}
