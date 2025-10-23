import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../../../core/services/network_info_service.dart';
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
import '../datasources/local/manufacturing_local_data_source.dart';
import '../datasources/remote/manufacturing_remote_data_source.dart';

class ManufacturingRepositoryImpl implements ManufacturingRepository {
  const ManufacturingRepositoryImpl({
    required this.manufacturingLocalDataSource,
    required this.manufacturingRemoteDataSource,
    required this.networkInfoService,
  });

  final ManufacturingLocalDataSource manufacturingLocalDataSource;
  final ManufacturingRemoteDataSource manufacturingRemoteDataSource;
  final NetworkInfoService networkInfoService;

  @override
  Future<Either<Failure, ProductionByOrganizationEntity>>
      getProductionByOrganization(
          GetProductionByOrganizationUseCaseParams params) async {
    try {
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result = await manufacturingRemoteDataSource
            .fetchProductionByOrganization(params);
        await manufacturingLocalDataSource.cacheProductionByOrganization(
            params, result);

        return Right(result);
      } else {
        final result = await manufacturingLocalDataSource
            .getProductionByOrganization(params);

        return Right(result);
      }
    } on CacheException catch (ce) {
      return Left(CacheFailure(
        message: ce.message,
        code: ce.code,
      ));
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
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result = await manufacturingRemoteDataSource
            .fetchProductionByBuilding(params);
        await manufacturingLocalDataSource.cacheProductionByBuilding(
            params, result);

        return Right(result);
      } else {
        final result =
            await manufacturingLocalDataSource.getProductionByBuilding(params);

        return Right(result);
      }
    } on CacheException catch (ce) {
      return Left(CacheFailure(
        message: ce.message,
        code: ce.code,
      ));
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
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result = await manufacturingRemoteDataSource
            .fetchSettingRatioByOrganization(params);
        await manufacturingLocalDataSource.cacheSettingRatioByOrganization(
            params, result);

        return Right(result);
      } else {
        final result = await manufacturingLocalDataSource
            .getSettingRatioByOrganization(params);

        return Right(result);
      }
    } on CacheException catch (ce) {
      return Left(CacheFailure(
        message: ce.message,
        code: ce.code,
      ));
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
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result = await manufacturingRemoteDataSource
            .fetchSettingRatioByBuilding(params);
        await manufacturingLocalDataSource.cacheSettingRatioByBuilding(
            params, result);

        return Right(result);
      } else {
        final result = await manufacturingLocalDataSource
            .getSettingRatioByBuilding(params);

        return Right(result);
      }
    } on CacheException catch (ce) {
      return Left(CacheFailure(
        message: ce.message,
        code: ce.code,
      ));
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
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result = await manufacturingRemoteDataSource
            .fetchCostBudgetByOrganization(params);
        await manufacturingLocalDataSource.cacheCostBudgetByOrganization(
            params, result);

        return Right(result);
      } else {
        final result = await manufacturingLocalDataSource
            .getCostBudgetByOrganization(params);

        return Right(result);
      }
    } on CacheException catch (ce) {
      return Left(CacheFailure(
        message: ce.message,
        code: ce.code,
      ));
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
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result = await manufacturingRemoteDataSource
            .fetchCostBudgetByCategory(params);
        await manufacturingLocalDataSource.cacheCostBudgetByCategory(
            params, result);

        return Right(result);
      } else {
        final result =
            await manufacturingLocalDataSource.getCostBudgetByCategory(params);

        return Right(result);
      }
    } on CacheException catch (ce) {
      return Left(CacheFailure(
        message: ce.message,
        code: ce.code,
      ));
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
