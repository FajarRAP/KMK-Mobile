import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../domain/entities/summary_entity.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../../domain/usecases/fetch_dashboard_summaries_use_case.dart';
import '../datasources/dashboard_remote_data_source.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  const DashboardRepositoryImpl({required this.dashboardRemoteDataSource});

  final DashboardRemoteDataSource dashboardRemoteDataSource;

  @override
  Future<Either<Failure, List<SummaryEntity>>> fetchDashboardSummaries(
      FetchDashboardSummariesUseCaseParams params) async {
    try {
      final result =
          await dashboardRemoteDataSource.fetchDashboardSummaries(params);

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

  @override
  Future<Either<Failure, Map<String, SummaryEntity>>>
      fetchDashboardSummariesMap(
          FetchDashboardSummariesUseCaseParams params) async {
    try {
      final result =
          await dashboardRemoteDataSource.fetchDashboardSummariesMap(params);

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
