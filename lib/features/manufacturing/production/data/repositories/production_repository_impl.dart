import 'dart:developer';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dartz/dartz.dart';
import 'package:kmk/core/error/failure.dart';
import 'package:kmk/features/manufacturing/production/data/datasources/production_remote_data_source.dart';
import 'package:kmk/features/manufacturing/production/domain/entities/production_building_entity.dart';
import 'package:kmk/features/manufacturing/production/domain/entities/production_line_entity.dart';
import 'package:kmk/features/manufacturing/production/domain/entities/production_threshold_entity.dart';
import 'package:kmk/features/manufacturing/production/domain/repositories/production_repository.dart';

class ProductionRepositoryImpl extends ProductionRepository {
  final ProductionRemoteDataSource productionRemoteDataSource;

  ProductionRepositoryImpl({required this.productionRemoteDataSource});

  @override
  Future<Either<Failure, List<ProductionBuildingEntity>>>
  getProductionByOrganizationId(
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
      final productionResultEither = await productionRemoteDataSource
          .getProductionByOrganizationId(
            accessToken,
            orgId,
            startDate,
            endDate,
          );

      return productionResultEither.fold(
        (failure) =>
            Left(Failure(message: failure.message, code: failure.code)),
        (productionResponseModel) {
          if (productionResponseModel.error) {
            return Left(
              Failure(
                message: productionResponseModel.message!,
                code: productionResponseModel.code,
              ),
            );
          } else {
            final buildings = productionResponseModel.data!;

            return Right(
              buildings.map((building) {
                log('building: ${building.toJson()}');
                return building.toEntity();
              }).toList(),
            );
          }
        },
      );
    }
  }

  @override
  Future<Either<Failure, List<ProductionLineEntity>>> getProductionByBuilding(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String building,
  ) async {
    // Check internet
    final List<ConnectivityResult> connectivityResult = await Connectivity()
        .checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.none)) {
      // No available network
      return const Left(Failure(message: 'No internet connection'));
    } else {
      // Available network
      final productionResultEither = await productionRemoteDataSource
          .getProductionByBuilding(
            accessToken,
            orgId,
            startDate,
            endDate,
            building,
          );

      return productionResultEither.fold(
        (failure) =>
            Left(Failure(message: failure.message, code: failure.code)),
        (productionByBuildingResponseModel) {
          log('jalan gk1');
          if (productionByBuildingResponseModel.error) {
            log('jalan gk2');

            return Left(
              Failure(
                message: productionByBuildingResponseModel.message!,
                code: productionByBuildingResponseModel.code,
              ),
            );
          } else {
            log('jalan gk3');

            final lines = productionByBuildingResponseModel.data!;

            return Right(lines.map((line) => line.toEntity()).toList());
          }
        },
      );
    }
  }

  @override
  Future<Either<Failure, ProductionThresholdEntity>> getProductionThreshold(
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
      final productionThresholdResultEither = await productionRemoteDataSource
          .getProductionThreshold(
            accessToken,
            orgId,
            startDate,
            endDate,
            category,
          );

      return productionThresholdResultEither.fold(
        (failure) =>
            Left(Failure(message: failure.message, code: failure.code)),
        (productionThresholdResponseModel) {
          if (productionThresholdResponseModel.error) {
            return Left(
              Failure(
                message: productionThresholdResponseModel.message!,
                code: productionThresholdResponseModel.code,
              ),
            );
          } else {
            final productionThresholdModel =
                productionThresholdResponseModel.data![0];

            return Right(productionThresholdModel.toEntity());
          }
        },
      );
    }
  }
}
