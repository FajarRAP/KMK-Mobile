import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dartz/dartz.dart';
import 'package:kmk/core/error/failure.dart';
import 'package:kmk/core/params/params.dart';
import 'package:kmk/features/health_and_safety/accidents/data/datasources/accidents_remote_data_source.dart';
import 'package:kmk/features/health_and_safety/accidents/domain/entities/accidents_data_entity.dart';
import 'package:kmk/features/health_and_safety/accidents/domain/entities/accidents_threshold_entity.dart';
import 'package:kmk/features/health_and_safety/accidents/domain/repositories/accidents_repository.dart';

class AccidentsRepositoryImpl extends AccidentsRepository {
  final AccidentsRemoteDataSource accidentsRemoteDataSource;

  AccidentsRepositoryImpl({required this.accidentsRemoteDataSource});

  @override
  Future<Either<Failure, AccidentsDataEntity>> getAccidentsByOrganization(
    GetDataByOrganizationParams params,
  ) async {
    // Check internet
    final List<ConnectivityResult> connectivityResult = await Connectivity()
        .checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.none)) {
      // No available network
      return const Left(Failure(message: 'No internet connection'));
    } else {
      // Available network
      final accidentsByOrganization = await accidentsRemoteDataSource
          .getAccidentsByOrganization(params);

      return accidentsByOrganization.fold(
        (failure) =>
            Left(Failure(message: failure.message, code: failure.code)),
        (data) {
          if (data.error!) {
            return Left(Failure(message: data.message!, code: data.code));
          } else {
            final summary = data.data!.first;

            return Right(summary.toEntity());
          }
        },
      );
    }
  }

  @override
  Future<Either<Failure, AccidentsThresholdEntity>> getAccidentsThreshold(
    ThresholdParams params,
  ) async {
    // Check internet
    final List<ConnectivityResult> connectivityResult = await Connectivity()
        .checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.none)) {
      // No available network
      return const Left(Failure(message: 'No internet connection'));
    } else {
      // Available network
      final accidentsThreshold = await accidentsRemoteDataSource
          .getAccidentsThreshold(params);

      return accidentsThreshold.fold(
        (failure) =>
            Left(Failure(message: failure.message, code: failure.code)),
        (data) {
          if (data.error!) {
            return Left(Failure(message: data.message!, code: data.code));
          } else {
            final thresholds = data.data!;

            final accidentsThreshold = thresholds.firstWhere(
              (element) => element.thresholdName == 'Accidents',
            );

            return Right(accidentsThreshold.toEntity());
          }
        },
      );
    }
  }
}
