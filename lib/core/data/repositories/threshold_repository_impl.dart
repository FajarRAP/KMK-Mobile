import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../domain/entities/threshold_entity.dart';
import '../../domain/repositories/threshold_repository.dart';
import '../../domain/usecases/get_threshold_by_category_use_case.dart';
import '../../error/failure.dart';
import '../../exceptions/exceptions.dart';
import '../datasources/remote/threshold_remote_data_source.dart';

class ThresholdRepositoryImpl implements ThresholdRepository {
  ThresholdRepositoryImpl(
      {required ThresholdRemoteDataSource thresholdRemoteDataSource})
      : _thresholdRemoteDataSource = thresholdRemoteDataSource;

  final ThresholdRemoteDataSource _thresholdRemoteDataSource;

  @override
  Future<Either<Failure, List<ThresholdEntity>>> getThresholdByCategory(
      GetThresholdByCategoryUseCaseParams params) async {
    try {
      final result =
          await _thresholdRemoteDataSource.getThresholdByCategory(params);

      return Right(result);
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
