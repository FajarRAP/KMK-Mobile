import 'dart:developer';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dartz/dartz.dart';
import 'package:kmk/features/customer_promise/sustainability/domain/entities/threshold/threshold_entity.dart';

import '../../../../../core/di/injections.dart';
import '../../../../../core/error/failure.dart';
import '../../../../../core/params/params.dart';
import '../../domain/entities/costing_mi_score_entity.dart';
import '../../domain/repositories/costing_mi_score_repository.dart';
import '../datasources/remote/costing_mi_score_remote_datasource.dart';
import '../models/costing_mi_score_response_model.dart';

class CostingMiScoreRepositoryImpl implements CostingMiScoreRepository {
  @override
  Future<Either<Failure, List<CostingMiScoreEntity>>> getMiScore(
    GetDataByOrganizationParams params,
  ) async {
    final connectivityResult = await Connectivity().checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.none)) {
      return const Left(Failure(message: 'No internet connection'));
    } else {
      try {
        final result = await injection<CostingMiScoreRemoteDataSource>()
            .getCostingMiScore(params);
        log('result getSustainabilityByOrganization: ${result.toJson()}');

        if (result.error) {
          return Left(Failure(message: result.message));
        } else {
          final data = CostingMiScoreResponseModel.fromJsonList(result.data!);
          return Right(data);
        }
      } catch (e) {
        return Left(Failure(message: '$e'));
      }
    }
  }

  @override
  Future<Either<Failure, List<ThresholdEntity>>> getCostingMiScoreThreshold(
    ThresholdParams params,
  ) async {
    final connectivityResult = await Connectivity().checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.none)) {
      return const Left(Failure(message: 'No internet connection'));
    } else {
      try {
        final result = await injection<CostingMiScoreRemoteDataSource>()
            .getCostingMiScoreThreshold(params);
        log('result getCostingMiScoreThreshold: ${result.toJson()}');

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
