import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../../../core/services/network_info_service.dart';
import '../../domain/entities/cost_defect_details_entity.dart';
import '../../domain/entities/cost_defect_organization_entity.dart';
import '../../domain/entities/cost_defect_qc_accuracy_entity.dart';
import '../../domain/entities/cost_defect_qc_detection_entity.dart';
import '../../domain/entities/costing_mi_score_entity.dart';
import '../../domain/entities/first_time_through_category_entity.dart';
import '../../domain/entities/first_time_through_entity.dart';
import '../../domain/entities/on_time_production_entity.dart';
import '../../domain/entities/sustainability_detail_entity.dart';
import '../../domain/entities/sustainability_entity.dart';
import '../../domain/repositories/customer_promise_repository.dart';
import '../../domain/usecases/fetch_cost_defect_by_organization_use_case.dart';
import '../../domain/usecases/fetch_cost_defect_details_use_case.dart';
import '../../domain/usecases/fetch_cost_defect_qc_accuracy_use_case.dart';
import '../../domain/usecases/fetch_cost_defect_qc_detection_use_case.dart';
import '../../domain/usecases/fetch_costing_mi_score_use_case.dart';
import '../../domain/usecases/fetch_first_time_through_categories_use_case.dart';
import '../../domain/usecases/fetch_first_time_through_use_case.dart';
import '../../domain/usecases/fetch_on_time_production_use_case.dart';
import '../../domain/usecases/fetch_sustainability_detail_use_case.dart';
import '../../domain/usecases/fetch_sustainability_use_case.dart';
import '../datasources/customer_promise_local_data_source.dart';
import '../datasources/customer_promise_remote_data_source.dart';

class CustomerPromiseRepositoryImpl implements CustomerPromiseRepository {
  const CustomerPromiseRepositoryImpl({
    required this.customerPromiseLocalDataSource,
    required this.customerPromiseRemoteDataSource,
    required this.networkInfoService,
  });

  final CustomerPromiseLocalDataSource customerPromiseLocalDataSource;
  final CustomerPromiseRemoteDataSource customerPromiseRemoteDataSource;
  final NetworkInfoService networkInfoService;

  @override
  Future<Either<Failure, FirstTimeThroughEntity>> fetchFirstTimeThrough(
      FetchFirstTimeThroughUseCaseParams params) async {
    try {
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result =
            await customerPromiseRemoteDataSource.fetchFirstTimeThrough(params);
        await customerPromiseLocalDataSource.cacheFirstTimeThrough(
            params, result);

        return Right(result);
      } else {
        final result =
            await customerPromiseLocalDataSource.getFirstTimeThrough(params);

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
  Future<Either<Failure, List<FirstTimeThroughCategoryEntity>>>
      fetchFirstTimeThroughCategories(
          FetchFirstTimeThroughCategoriesUseCaseParams params) async {
    try {
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result = await customerPromiseRemoteDataSource
            .fetchFirstTimeThroughCategories(params);
        await customerPromiseLocalDataSource.cacheFirstTimeThroughCategory(
            params, result);
        return Right(result);
      } else {
        final result = await customerPromiseLocalDataSource
            .getFirstTimeThroughCategory(params);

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
  Future<Either<Failure, SustainabilityEntity>> fetchSustainability(
      FetchSustainabilityUseCaseParams params) async {
    try {
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result =
            await customerPromiseRemoteDataSource.fetchSustainability(params);
        await customerPromiseLocalDataSource.cacheSustainability(
            params, result);

        return Right(result);
      } else {
        final result =
            await customerPromiseLocalDataSource.getSustainability(params);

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
  Future<Either<Failure, List<SustainabilityDetailEntity>>>
      fetchSustainabilityDetails(
          FetchSustainabilityDetailUseCaseParams params) async {
    try {
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result = await customerPromiseRemoteDataSource
            .fetchSustainabilityDetails(params);
        await customerPromiseLocalDataSource.cacheSustainabilityDetail(
            params, result);

        return Right(result);
      } else {
        final result = await customerPromiseLocalDataSource
            .getSustainabilityDetail(params);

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
  Future<Either<Failure, List<OnTimeProductionEntity>>> fetchOnTimeProduction(
      FetchOnTimeProductionUseCaseParams params) async {
    try {
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result =
            await customerPromiseRemoteDataSource.fetchOnTimeProduction(params);
        await customerPromiseLocalDataSource.cacheOnTimeProduction(
            params, result);

        return Right(result);
      } else {
        final result =
            await customerPromiseLocalDataSource.getOnTimeProduction(params);

        return Right(result);
      }
    } on CacheException catch (ce) {
      return Left(CacheFailure(
        message: ce.message,
        code: ce.code,
      ));
    } on NotFoundException catch (ne) {
      return Left(NotFoundFailure(
        message: '',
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
  Future<Either<Failure, List<CostingMiScoreEntity>>> fetchCostingMiScore(
      FetchCostingMiScoreUseCaseParams params) async {
    try {
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result =
            await customerPromiseRemoteDataSource.fetchCostingMiScore(params);
        await customerPromiseLocalDataSource.cacheCostingMiScore(
            params, result);

        return Right(result);
      } else {
        final result =
            await customerPromiseLocalDataSource.getCostingMiScore(params);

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
  Future<Either<Failure, List<CostDefectOrganizationEntity>>>
      fetchCostDefectByOrganization(
          FetchCostDefectByOrganizationUseCaseParams params) async {
    try {
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result = await customerPromiseRemoteDataSource
            .fetchCostDefectByOrganization(params);
        await customerPromiseLocalDataSource.cacheCostDefectByOrganization(
            params, result);

        return Right(result);
      } else {
        final result = await customerPromiseLocalDataSource
            .getCostDefectByOrganization(params);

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
  Future<Either<Failure, CostDefectDetailsEntity>> fetchCostDefectDetails(
      FetchCostDefectDetailsUseCaseParams params) async {
    try {
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result = await customerPromiseRemoteDataSource
            .fetchCostDefectDetails(params);
        await customerPromiseLocalDataSource.cacheCostDefectDetails(
            params, result);
        return Right(result);
      } else {
        final result =
            await customerPromiseLocalDataSource.getCostDefectDetails(params);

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
  Future<Either<Failure, CostDefectQcDetectionEntity>>
      fetchCostDefectQcDetection(
          FetchCostDefectQcDetectionUseCaseParams params) async {
    try {
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result = await customerPromiseRemoteDataSource
            .fetchCostDefectQcDetection(params);
        await customerPromiseLocalDataSource.cacheCostDefectQcDetection(
            params, result);

        return Right(result);
      } else {
        final result = await customerPromiseLocalDataSource
            .getCostDefectQcDetection(params);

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
  Future<Either<Failure, CostDefectQcAccuracyEntity>> fetchCostDefectQcAccuracy(
      FetchCostDefectQcAccuracyUseCaseParams params) async {
    try {
      final hasConnection = await networkInfoService.hasConnection;
      if (hasConnection) {
        final result = await customerPromiseRemoteDataSource
            .fetchCostDefectQcAccuracy(params);
        await customerPromiseLocalDataSource.cacheCostDefectQcAccuracy(
            params, result);

        return Right(result);
      } else {
        final result = await customerPromiseLocalDataSource
            .getCostDefectQcAccuracy(params);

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
}
