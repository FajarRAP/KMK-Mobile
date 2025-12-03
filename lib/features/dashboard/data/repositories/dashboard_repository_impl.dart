import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../../../core/services/network_info_service.dart';
import '../../domain/entities/summary_entity.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../../domain/usecases/fetch_dashboard_summaries_use_case.dart';
import '../datasources/dashboard_local_data_source.dart';
import '../datasources/dashboard_remote_data_source.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  const DashboardRepositoryImpl({
    required this.dashboardLocalDataSource,
    required this.dashboardRemoteDataSource,
    required this.networkInfoService,
  });

  final DashboardLocalDataSource dashboardLocalDataSource;
  final DashboardRemoteDataSource dashboardRemoteDataSource;
  final NetworkInfoService networkInfoService;

  @override
  Future<Either<Failure, List<SummaryEntity>>> fetchDashboardSummaries(
      FetchDashboardSummariesUseCaseParams params) async {
    try {
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result =
            await dashboardRemoteDataSource.fetchDashboardSummaries(params);
        await dashboardLocalDataSource.cacheDashboardSummaries(params, result);

        return Right(result);
      } else {
        final localResult =
            await dashboardLocalDataSource.fetchDashboardSummaries(params);

        return Right(localResult);
      }
    } on CacheException catch (ce) {
      return Left(CacheFailure(
        message: ce.message,
        code: ce.code,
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

  @override
  Future<Either<Failure, Map<String, SummaryEntity>>>
      fetchDashboardSummariesMap(
          FetchDashboardSummariesUseCaseParams params) async {
    try {
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result =
            await dashboardRemoteDataSource.fetchDashboardSummariesMap(params);
        await dashboardLocalDataSource.cacheDashboardSummariesMap(
            params, result);

        return Right(result);
      } else {
        final localResult =
            await dashboardLocalDataSource.fetchDashboardSummariesMap(params);

        return Right(localResult);
      }
    } on CacheException catch (ce) {
      return Left(CacheFailure(
        message: ce.message,
        code: ce.code,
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
