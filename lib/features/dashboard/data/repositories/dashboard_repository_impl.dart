import 'dart:developer';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../domain/entities/summary_dashboard_entity.dart';
import '../../domain/entities/summary_entity.dart';
import '../../domain/entities/treshold_entity.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../../domain/usecases/fetch_dashboard_summaries_use_case.dart';
import '../datasources/dashboard_remote_data_source.dart';

class DashboardRepositoryImpl extends DashboardRepository {
  final DashboardRemoteDataSource dashboardRemoteDataSource;

  DashboardRepositoryImpl({required this.dashboardRemoteDataSource});

  @override
  Future<Either<Failure, SummaryDashboardEntity>> getSummaryDashboard(
    String accessToken,
    String startDate,
    String endDate,
    String periodCategory,
  ) async {
    // Check internet
    final List<ConnectivityResult> connectivityResult =
        await Connectivity().checkConnectivity();
    log('connectivityResult: $connectivityResult');

    if (connectivityResult.contains(ConnectivityResult.none)) {
      // No available network
      return const Left(Failure(message: 'No internet connection'));
    } else {
      // Available network
      final summaryDashboardResponse = await dashboardRemoteDataSource
          .getSummaryDashboard(accessToken, startDate, endDate, periodCategory);

      return summaryDashboardResponse.fold(
        (failure) {
          return Left(Failure(message: failure.message, code: failure.code));
        },
        (summaryDashboardResponseModel) {
          if (summaryDashboardResponseModel.error) {
            return Left(
              Failure(
                message: summaryDashboardResponseModel.message!,
                code: summaryDashboardResponseModel.code,
              ),
            );
          } else {
            final summaryDashboardModel =
                summaryDashboardResponseModel.data!.first;

            return Right(summaryDashboardModel.toEntity());
          }
        },
      );
    }
  }

  @override
  Future<Either<Failure, List<TresholdEntity>>> getTresholdSettings(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
  ) async {
    // Check internet
    final List<ConnectivityResult> connectivityResult =
        await Connectivity().checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.none)) {
      // No available network
      return const Left(Failure(message: 'No internet connection'));
    } else {
      // Available network
      final tresholdResponse = await dashboardRemoteDataSource
          .getTresholdSettings(accessToken, orgId, startDate, endDate);

      return tresholdResponse.fold(
        (failure) =>
            Left(Failure(message: failure.message, code: failure.code)),
        (tresholdResponse) {
          if (tresholdResponse.error) {
            return Left(
              Failure(
                message: tresholdResponse.message!,
                code: tresholdResponse.code,
              ),
            );
          } else {
            final tresholds = tresholdResponse.data!;

            return Right(
              tresholds.map((treshold) => treshold.toEntity()).toList(),
            );
          }
        },
      );
    }
  }
}

class DashboardRepositoriesImpl extends DashboardRepositories {
  DashboardRepositoriesImpl({required this.remoteDataSources});

  final DashboardRemoteDataSourcesV2 remoteDataSources;

  @override
  Future<Either<Failure, List<SummaryEntity>>> fetchDashboardSummaries(
      FetchDashboardSummariesUseCaseParams params) async {
    try {
      final result = await remoteDataSources.fetchDashboardSummaries(params);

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
    } on InternalException catch (ie) {
      return Left(Failure(
        message: ie.message,
        code: ie.code,
      ));
    }
  }
}
