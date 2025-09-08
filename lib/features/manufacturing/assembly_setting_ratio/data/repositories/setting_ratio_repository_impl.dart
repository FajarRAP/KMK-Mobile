import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dartz/dartz.dart';

import '../../../../../core/error/failure.dart';
import '../../domain/entities/setting_ratio_building_entity.dart';
import '../../domain/entities/setting_ratio_line_entity.dart';
import '../../domain/entities/setting_ratio_threshold_entity.dart';
import '../../domain/repositories/setting_ratio_repository.dart';
import '../datasources/setting_ratio_remote_data_source.dart';

class SettingRatioRepositoryImpl extends SettingRatioRepository {
  final SettingRatioRemoteDataSource settingRatioRemoteDataSource;

  SettingRatioRepositoryImpl({required this.settingRatioRemoteDataSource});

  @override
  Future<Either<Failure, List<SettingRatioLineEntity>>>
  getSettingRatioByBuilding(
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
      final settingRatioByBuilding = await settingRatioRemoteDataSource
          .getSettingRatioByBuilding(
            accessToken,
            orgId,
            startDate,
            endDate,
            building,
          );

      return settingRatioByBuilding.fold(
        (failure) =>
            Left(Failure(message: failure.message, code: failure.code)),
        (settingRatioByBuildingResponseModel) {
          if (settingRatioByBuildingResponseModel.error) {
            return Left(
              Failure(
                message: settingRatioByBuildingResponseModel.message!,
                code: settingRatioByBuildingResponseModel.code,
              ),
            );
          } else {
            final lines = settingRatioByBuildingResponseModel.data!;

            return Right(lines.map((building) => building.toEntity()).toList());
          }
        },
      );
    }
  }

  @override
  Future<Either<Failure, List<SettingRatioBuildingEntity>>>
  getSettingRatioByOrganization(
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
      final settingRatioByOrganization = await settingRatioRemoteDataSource
          .getSettingRatioByOrganization(
            accessToken,
            orgId,
            startDate,
            endDate,
          );

      return settingRatioByOrganization.fold(
        (failure) =>
            Left(Failure(message: failure.message, code: failure.code)),
        (settingRatioByOrganizationResponseModel) {
          if (settingRatioByOrganizationResponseModel.error) {
            return Left(
              Failure(
                message: settingRatioByOrganizationResponseModel.message!,
                code: settingRatioByOrganizationResponseModel.code,
              ),
            );
          } else {
            final buildings = settingRatioByOrganizationResponseModel.data!;

            return Right(
              buildings.map((building) => building.toEntity()).toList(),
            );
          }
        },
      );
    }
  }

  @override
  Future<Either<Failure, SettingRatioThresholdEntity>> getSettingRatioThreshold(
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
      final settingRatioThreshold = await settingRatioRemoteDataSource
          .getSettingRatioThreshold(
            accessToken,
            orgId,
            startDate,
            endDate,
            category,
          );

      return settingRatioThreshold.fold(
        (failure) =>
            Left(Failure(message: failure.message, code: failure.code)),
        (settingRatioThresholdResponseModel) {
          if (settingRatioThresholdResponseModel.error) {
            return Left(
              Failure(
                message: settingRatioThresholdResponseModel.message!,
                code: settingRatioThresholdResponseModel.code,
              ),
            );
          } else {
            final settingRatioThresholdModel =
                settingRatioThresholdResponseModel.data![0];

            return Right(settingRatioThresholdModel.toEntity());
          }
        },
      );
    }
  }
}
