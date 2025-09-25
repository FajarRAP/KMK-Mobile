import 'dart:developer';

import 'package:dartz/dartz.dart';

import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../domain/entities/setting_ratio_by_building_entity.dart';
import '../../domain/entities/setting_ratio_by_organization_entity.dart';
import '../../domain/repositories/manufacturing_repository.dart';
import '../../domain/usecases/get_setting_ratio_by_building_use_case.dart';
import '../../domain/usecases/get_setting_ratio_by_organization_use_case.dart';
import '../../domain/usecases/get_setting_ratio_threshold_use_case.dart';
import '../datasources/remote/manufacturing_remote_data_source.dart';

class ManufacturingRepositoryImpl implements ManufacturingRepository {
  ManufacturingRepositoryImpl({required this.remoteDataSource});

  final ManufacturingRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, SettingRatioByOrganizationEntity>>
      getSettingRatioByOrganization(
          GetSettingRatioByOrganizationUseCaseParams params) async {
    try {
      final result =
          await remoteDataSource.getSettingRatioByOrganization(params);

      return Right(result);
    } on NotFoundException catch (ne) {
      return Left(
        NotFoundFailure(
          message: ne.message,
          code: ne.statusCode,
        ),
      );
    } on ServerException catch (se) {
      return Left(
        ServerFailure(
          message: se.message,
          code: se.statusCode,
        ),
      );
    } on InternalException catch (ie) {
      return Left(
        Failure(
          message: ie.message,
          code: ie.code,
        ),
      );
    }
  }

  @override
  Future<Either<Failure, List<SettingRatioByBuildingEntity>>>
      getSettingRatioByBuilding(
          GetSettingRatioByBuildingUseCaseParams params) async {
    try {
      final result = await remoteDataSource.getSettingRatioByBuilding(params);

      return Right(result);
    } on NotFoundException catch (ne) {
      return Left(
        NotFoundFailure(
          message: ne.message,
          code: ne.statusCode,
        ),
      );
    } on ServerException catch (se) {
      return Left(
        ServerFailure(
          message: se.message,
          code: se.statusCode,
        ),
      );
    } on InternalException catch (ie) {
      return Left(
        Failure(
          message: ie.message,
          code: ie.code,
        ),
      );
    }
  }

  @override
  Future<Either<Failure, ThresholdEntity>> getSettingRatioThreshold(
      GetSettingRatioThresholdUseCaseParams params) async {
    try {
      final result = await remoteDataSource.getSettingRatioThreshold(params);
      log('result setting ratio threshold: ${result}');

      return Right(result);
    } on NotFoundException catch (ne) {
      return Left(
        NotFoundFailure(
          message: ne.message,
          code: ne.statusCode,
        ),
      );
    } on ServerException catch (se) {
      return Left(
        ServerFailure(
          message: se.message,
          code: se.statusCode,
        ),
      );
    } on InternalException catch (ie) {
      return Left(
        Failure(
          message: ie.message,
          code: ie.code,
        ),
      );
    }
  }
}
