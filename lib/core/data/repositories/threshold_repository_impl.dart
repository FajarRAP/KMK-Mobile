import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../domain/entities/threshold_entity.dart';
import '../../domain/repositories/threshold_repository.dart';
import '../../domain/usecases/get_threshold_by_category_use_case.dart';
import '../../error/failure.dart';
import '../../exceptions/exceptions.dart';
import '../../services/network_info_service.dart';
import '../datasources/local/threshold_local_data_source.dart';
import '../datasources/remote/threshold_remote_data_source.dart';

class ThresholdRepositoryImpl implements ThresholdRepository {
  const ThresholdRepositoryImpl({
    required this.thresholdLocalDataSource,
    required this.thresholdRemoteDataSource,
    required this.networkInfoService,
  });

  final ThresholdLocalDataSource thresholdLocalDataSource;
  final ThresholdRemoteDataSource thresholdRemoteDataSource;
  final NetworkInfoService networkInfoService;

  @override
  Future<Either<Failure, List<ThresholdEntity>>> getThresholdByCategory(
      GetThresholdByCategoryUseCaseParams params) async {
    try {
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result =
            await thresholdRemoteDataSource.getThresholdByCategory(params);
        await thresholdLocalDataSource.cacheThreshold(params.boxKey, result);

        return Right(result);
      } else {
        final result =
            await thresholdLocalDataSource.getThresholdByCategory(params);

        return Right(result);
      }
    } on CacheException catch (ce) {
      return Left(CacheFailure(
        message: ce.message,
        code: 500,
      ));
    } on NotFoundException catch (nfe) {
      return Left(NotFoundFailure(
        message: nfe.message,
        code: nfe.statusCode,
      ));
    } on ServerException catch (se) {
      return Left(ServerFailure(
        message: se.message,
        code: se.statusCode,
      ));
    } on SocketException catch (se) {
      return Left(NetworkFailure(
        message: se.message,
        code: 500,
      ));
    } on InternalException catch (ie) {
      return Left(Failure(
        message: ie.message,
        code: ie.code,
      ));
    }
  }
}
