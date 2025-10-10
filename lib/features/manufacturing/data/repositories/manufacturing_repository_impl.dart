import 'dart:developer';
import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../domain/entities/cost_budget_entity.dart';
import '../../domain/entities/production_by_building_entity.dart';
import '../../domain/entities/production_by_organization_entity.dart';
import '../../domain/entities/setting_ratio_by_building_entity.dart';
import '../../domain/entities/setting_ratio_by_organization_entity.dart';
import '../../domain/repositories/manufacturing_repository.dart';
import '../../domain/usecases/get_cost_budget_by_category_use_case.dart';
import '../../domain/usecases/get_cost_budget_by_organization_use_case.dart';
import '../../domain/usecases/get_production_by_building_use_case .dart';
import '../../domain/usecases/get_production_by_organization_use_case.dart';
import '../../domain/usecases/get_setting_ratio_by_building_use_case.dart';
import '../../domain/usecases/get_setting_ratio_by_organization_use_case.dart';
import '../../domain/usecases/get_setting_ratio_threshold_use_case.dart';
import '../datasources/remote/manufacturing_remote_data_source.dart';

class ManufacturingRepositoryImpl implements ManufacturingRepository {
  const ManufacturingRepositoryImpl(
      {required this.manufacturingRemoteDataSource});

  final ManufacturingRemoteDataSource manufacturingRemoteDataSource;

  @override
  Future<Either<Failure, ProductionByOrganizationEntity>>
      getProductionByOrganization(
          GetProductionByOrganizationUseCaseParams params) async {
    try {
      final result = await manufacturingRemoteDataSource
          .getProductionByOrganization(params);

      return Right(result);
    } on NotFoundException catch (ne) {
      return Left(NotFoundFailure(
        message: ne.message,
        code: ne.statusCode,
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
  Future<Either<Failure, List<ProductionByBuildingEntity>>>
      getProductionByBuilding(
          GetProductionByBuildingUseCaseParams params) async {
    try {
      final result =
          await manufacturingRemoteDataSource.getProductionByBuilding(params);

      return Right(result);
    } on NotFoundException catch (ne) {
      return Left(NotFoundFailure(
        message: ne.message,
        code: ne.statusCode,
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
  Future<Either<Failure, SettingRatioByOrganizationEntity>>
      getSettingRatioByOrganization(
          GetSettingRatioByOrganizationUseCaseParams params) async {
    try {
      final result = await manufacturingRemoteDataSource
          .getSettingRatioByOrganization(params);

      return Right(result);
    } on NotFoundException catch (ne) {
      return Left(NotFoundFailure(
        message: ne.message,
        code: ne.statusCode,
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
  Future<Either<Failure, List<SettingRatioByBuildingEntity>>>
      getSettingRatioByBuilding(
          GetSettingRatioByBuildingUseCaseParams params) async {
    try {
      final result =
          await manufacturingRemoteDataSource.getSettingRatioByBuilding(params);

      return Right(result);
    } on NotFoundException catch (ne) {
      return Left(NotFoundFailure(
        message: ne.message,
        code: ne.statusCode,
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
  Future<Either<Failure, ThresholdEntity>> getSettingRatioThreshold(
      GetSettingRatioThresholdUseCaseParams params) async {
    try {
      final result =
          await manufacturingRemoteDataSource.getSettingRatioThreshold(params);
      log('result setting ratio threshold: ${result}');

      return Right(result);
    } on NotFoundException catch (ne) {
      return Left(NotFoundFailure(
        message: ne.message,
        code: ne.statusCode,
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
  Future<Either<Failure, List<CostBudgetEntity>>> getCostBudgetByOrganization(
      GetCostBudgetByOrganizationUseCaseParams params) async {
    try {
      final result = await manufacturingRemoteDataSource
          .getCostBudgetByOrganization(params);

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
  Future<Either<Failure, List<CostBudgetEntity>>> getCostBudgetByCategory(
      GetCostBudgetByCategoryUseCaseParams params) async {
    try {
      final result =
          await manufacturingRemoteDataSource.getCostBudgetByCategory(params);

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
