import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../../../core/services/network_info_service.dart';
import '../../domain/entities/accidents_by_organization/accidents_summary_entity.dart';
import '../../domain/entities/accidents_details/accidents_detail_entity.dart';
import '../../domain/entities/audit_compliance_detailed_entity.dart';
import '../../domain/entities/audit_compliance_summary_entity.dart';
import '../../domain/entities/audit_finding_entity.dart';
import '../../domain/entities/near_miss_by_org/near_miss_entity.dart';
import '../../domain/entities/near_miss_details/near_miss_detail_entity.dart';
import '../../domain/repositories/health_safety_repository.dart';
import '../../domain/usecases/fetch_audit_compliance_details_use_case.dart';
import '../../domain/usecases/fetch_audit_compliance_use_case.dart';
import '../../domain/usecases/fetch_audit_findings_use_case.dart';
import '../../domain/usecases/fetch_near_miss_details_use_case.dart';
import '../../domain/usecases/fetch_near_miss_use_case.dart';
import '../../domain/usecases/get_accidents_by_organization_use_case.dart';
import '../../domain/usecases/get_accidents_details_use_case.dart';
import '../datasources/health_safety_local_data_source.dart';
import '../datasources/health_safety_remote_data_source.dart';

class HealthSafetyRepositoryImpl implements HealthSafetyRepository {
  const HealthSafetyRepositoryImpl({
    required this.healthSafetyLocalDataSource,
    required this.healthSafetyRemoteDataSource,
    required this.networkInfoService,
  });

  final HealthSafetyLocalDataSource healthSafetyLocalDataSource;
  final HealthSafetyRemoteDataSource healthSafetyRemoteDataSource;
  final NetworkInfoService networkInfoService;

  @override
  Future<Either<Failure, AuditComplianceSummaryEntity>> fetchAuditCompliance(
      FetchAuditComplianceUseCaseParams params) async {
    try {
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result =
            await healthSafetyRemoteDataSource.fetchAuditCompliance(params);
        await healthSafetyLocalDataSource.cacheAuditCompliance(params, result);

        return Right(result);
      } else {
        final result =
            await healthSafetyLocalDataSource.getAuditCompliance(params);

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
  Future<Either<Failure, List<AuditFindingEntity>>> fetchAuditFindings(
      FetchAuditFindingsUseCaseParams params) async {
    try {
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result =
            await healthSafetyRemoteDataSource.fetchAuditFindings(params);
        await healthSafetyLocalDataSource.cacheAuditFindings(params, result);

        return Right(result);
      } else {
        final result =
            await healthSafetyLocalDataSource.getAuditFindings(params);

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
  Future<Either<Failure, NearMissEntity>> fetchNearMiss(
      FetchNearMissUseCaseParams params) async {
    try {
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result = await healthSafetyRemoteDataSource.fetchNearMiss(params);
        await healthSafetyLocalDataSource.cacheNearMiss(params, result);

        return Right(result);
      } else {
        final result = await healthSafetyLocalDataSource.getNearMiss(params);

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
      return Left(
        ServerFailure(
          message: se.message,
          code: se.statusCode,
        ),
      );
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
  Future<Either<Failure, List<NearMissDetailsEntity>>> fetchNearMissDetails(
      FetchNearMissDetailsUseCaseParams params) async {
    try {
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result =
            await healthSafetyRemoteDataSource.fetchNearMissDetails(params);
        await healthSafetyLocalDataSource.cacheNearMissDetails(params, result);

        return Right(result);
      } else {
        final result =
            await healthSafetyLocalDataSource.getNearMissDetails(params);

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
      return Left(
        ServerFailure(
          message: se.message,
          code: se.statusCode,
        ),
      );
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
  Future<Either<Failure, AccidentsSummaryEntity>> getAccidentsByOrganization(
      GetAccidentsByOrganizationUseCaseParams params) async {
    try {
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result = await healthSafetyRemoteDataSource
            .getAccidentsByOrganization(params);
        await healthSafetyLocalDataSource.cacheAccidentsByOrganization(
            params, result);

        return Right(result);
      } else {
        final result = await healthSafetyLocalDataSource
            .getAccidentsByOrganization(params);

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
      return Left(
        ServerFailure(
          message: se.message,
          code: se.statusCode,
        ),
      );
    } on InternalException catch (ie) {
      return Left(Failure(
        message: ie.message,
        code: ie.code,
      ));
    }
  }

  @override
  Future<Either<Failure, List<AccidentsDetailL2Entity>>> getAccidentsDetails(
      GetAccidentsDetailsUseCaseParams params) async {
    try {
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result =
            await healthSafetyRemoteDataSource.getAccidentsDetails(params);
        await healthSafetyLocalDataSource.cacheAccidentsDetails(params, result);

        return Right(result);
      } else {
        final result =
            await healthSafetyLocalDataSource.getAccidentsDetails(params);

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
      return Left(
        ServerFailure(
          message: se.message,
          code: se.statusCode,
        ),
      );
    } on InternalException catch (ie) {
      return Left(Failure(
        message: ie.message,
        code: ie.code,
      ));
    }
  }

  @override
  Future<Either<Failure, List<AuditComplianceDetailedEntity>>>
      fetchAuditComplianceDetails(
          FetchAuditComplianceDetailsUseCaseParams params) async {
    try {
      final hasConnection = await networkInfoService.hasConnection;

      if (hasConnection) {
        final result = await healthSafetyRemoteDataSource
            .fetchAuditComplianceDetails(params);
        await healthSafetyLocalDataSource.cacheAuditComplianceDetails(
            params, result);

        return Right(result);
      } else {
        final result =
            await healthSafetyLocalDataSource.getAuditComplianceDetails(params);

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
      return Left(
        ServerFailure(
          message: se.message,
          code: se.statusCode,
        ),
      );
    } on InternalException catch (ie) {
      return Left(Failure(
        message: ie.message,
        code: ie.code,
      ));
    }
  }
}
