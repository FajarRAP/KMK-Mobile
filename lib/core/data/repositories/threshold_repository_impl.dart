import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../domain/entities/threshold_entity.dart';
import '../../domain/repositories/threshold_repository.dart';
import '../../domain/usecases/get_threshold_by_category_use_case.dart';
import '../../error/failure.dart';
import '../../exceptions/exceptions.dart';
import '../../shared/shared_methods.dart';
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
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }
}
