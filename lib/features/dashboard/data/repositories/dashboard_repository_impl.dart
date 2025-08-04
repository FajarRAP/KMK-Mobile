import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../domain/entities/summary_dashboard_entity.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../datasources/dashboard_remote_data_source.dart';

class DashboardRepositoryImpl extends DashboardRepository {
  final DashboardRemoteDataSource dashboardRemoteDataSource;

  DashboardRepositoryImpl({required this.dashboardRemoteDataSource, required});

  @override
  getAccessCredentials() {
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, SummaryDashboardEntity>> getSummaryDashboard(
    DashboardParams params,
    String? accessToken,
  ) async {
    // Check internet
    final List<ConnectivityResult> connectivityResult = await Connectivity()
        .checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.none)) {
      // No available network
      return const Left(Failure(message: 'Koneksi terputus'));
    } else {
      // Available network
      // Get data from remote datasource
      final summaryDashboardResponse = await dashboardRemoteDataSource
          .getSummaryDashboard(params, accessToken);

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
}
