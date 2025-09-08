import 'dart:developer';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dartz/dartz.dart';
import 'package:kmk/features/customer_promise/sustainability/domain/entities/threshold/threshold_entity.dart';

import '../../../../../core/error/failure.dart';
import '../../../../../core/params/params.dart';
import '../../domain/entities/by_organization/sustainability_by_organization_entity.dart';
import '../../domain/repositories/sustainability_repository.dart';
import '../datasources/remote/sustainability_remote_datasource.dart';

class SustainabilityRepositoryImpl extends SustainabilityRepository {
  final SustainabilityRemoteDataSource sustainabilityRemoteDatasource;

  SustainabilityRepositoryImpl({required this.sustainabilityRemoteDatasource});

  @override
  Future<Either<Failure, SustainabilityByOrganizationEntity>>
  getSustainabilityByOrganization(GetDataByOrganizationParams params) async {
    final connectivityResult = await Connectivity().checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.none)) {
      return const Left(Failure(message: 'No internet connection'));
    } else {
      try {
        final result = await sustainabilityRemoteDatasource
            .getSustainabilityByOrganization(params);
        log('result getSustainabilityByOrganization: ${result.toJson()}');

        if (result.error) {
          return Left(Failure(message: result.message));
        } else {
          return Right(result.data!.toEntity());
        }
      } catch (e) {
        return Left(Failure(message: '$e'));
      }
    }
  }

  @override
  Future<Either<Failure, List<ThresholdEntity>>> getSustainabilityThreshold(
    ThresholdParams params,
  ) async {
    final connectivityResult = await Connectivity().checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.none)) {
      return const Left(Failure(message: 'No internet connection'));
    } else {
      try {
        final result = await sustainabilityRemoteDatasource
            .getSustainabilityThresholds(params);
        log('result getSustainabilityThreshold: ${result.toJson()}');

        if (result.error) {
          return Left(Failure(message: result.message));
        } else {
          return Right(result.toEntity());
        }
      } catch (e) {
        return Left(Failure(message: '$e'));
      }
    }
  }
}
