import 'dart:developer';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dartz/dartz.dart';

import '../../../../../core/error/failure.dart';
import '../../domain/entities/cost_budget_threshold_entity.dart';
import '../../domain/entities/cost_budget_type_entity.dart';
import '../../domain/repositories/cost_budget_repository.dart';
import '../datasources/cost_budget_remote_data_source.dart';

class CostBudgetRepositoryImpl extends CostBudgetRepository {
  final CostBudgetRemoteDataSource costBudgetRemoteDataSource;

  CostBudgetRepositoryImpl({required this.costBudgetRemoteDataSource});

  @override
  Future<Either<Failure, List<CostBudgetTypeEntity>>> getCostBudgetByCategory(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String category,
  ) async {
    // Check internet
    final List<ConnectivityResult> connectivityResult = await Connectivity()
        .checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.none)) {
      // No available network
      return const Left(Failure(message: 'No internet connection'));
    } else {
      // Available network
      final costBudgetByBuilding = await costBudgetRemoteDataSource
          .getCostBudgetByCategory(
            accessToken,
            orgId,
            startDate,
            endDate,
            category,
          );

      return costBudgetByBuilding.fold(
        (failure) =>
            Left(Failure(message: failure.message, code: failure.code)),
        (costBudgetByBuildingResponseModel) {
          if (costBudgetByBuildingResponseModel.error) {
            return Left(
              Failure(
                message: costBudgetByBuildingResponseModel.message!,
                code: costBudgetByBuildingResponseModel.code,
              ),
            );
          } else {
            final lines = costBudgetByBuildingResponseModel.data!;

            return Right(lines.map((building) => building.toEntity()).toList());
          }
        },
      );
    }
  }

  @override
  Future<Either<Failure, List<CostBudgetTypeEntity>>>
  getCostBudgetByOrganization(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
  ) async {
    // Check internet
    final List<ConnectivityResult> connectivityResult = await Connectivity()
        .checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.none)) {
      // No available network
      return const Left(Failure(message: 'No internet connection'));
    } else {
      // Available network
      final costBudgetByOrganization = await costBudgetRemoteDataSource
          .getCostBudgetByOrganization(accessToken, orgId, startDate, endDate);

      return costBudgetByOrganization.fold(
        (failure) =>
            Left(Failure(message: failure.message, code: failure.code)),
        (costBudgetByOrganizationResponseModel) {
          if (costBudgetByOrganizationResponseModel.error) {
            return Left(
              Failure(
                message: costBudgetByOrganizationResponseModel.message!,
                code: costBudgetByOrganizationResponseModel.code,
              ),
            );
          } else {
            final buildings = costBudgetByOrganizationResponseModel.data!;

            return Right(
              buildings.map((building) => building.toEntity()).toList(),
            );
          }
        },
      );
    }
  }

  @override
  Future<Either<Failure, CostBudgetThresholdEntity>> getCostBudgetThreshold(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String category,
  ) async {
    // Check internet
    final List<ConnectivityResult> connectivityResult = await Connectivity()
        .checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.none)) {
      // No available network
      return const Left(Failure(message: 'No internet connection'));
    } else {
      // Available network
      final costBudgetRatioThreshold = await costBudgetRemoteDataSource
          .getCostBudgetThreshold(
            accessToken,
            orgId,
            startDate,
            endDate,
            category,
          );

      return costBudgetRatioThreshold.fold(
        (failure) =>
            Left(Failure(message: failure.message, code: failure.code)),
        (costBudgetThresholdResponseModel) {
          if (costBudgetThresholdResponseModel.error) {
            return Left(
              Failure(
                message: costBudgetThresholdResponseModel.message!,
                code: costBudgetThresholdResponseModel.code,
              ),
            );
          } else {
            final costBudgetThresholdModel =
                costBudgetThresholdResponseModel.data![0];
            log(
              'costBudgetThresholdModel: ${costBudgetThresholdModel.toJson()}',
            );

            return Right(costBudgetThresholdModel.toEntity());
          }
        },
      );
    }
  }
}
