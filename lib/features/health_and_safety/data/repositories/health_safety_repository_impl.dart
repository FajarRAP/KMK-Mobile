import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../domain/entities/accidents_by_organization/accidents_summary_entity.dart';
import '../../domain/entities/accidents_details/accidents_detail_entity.dart';
import '../../domain/entities/audit_compliance_summary_entity.dart';
import '../../domain/entities/audit_finding_entity.dart';
import '../../domain/entities/near_miss_by_org/near_miss_entity.dart';
import '../../domain/entities/near_miss_details/near_miss_detail_entity.dart';
import '../../domain/repositories/health_safety_repository.dart';
import '../../domain/usecases/fetch_audit_compliance_use_case.dart';
import '../../domain/usecases/fetch_audit_findings_use_case.dart';
import '../../domain/usecases/fetch_near_miss_details_use_case.dart';
import '../../domain/usecases/fetch_near_miss_use_case.dart';
import '../../domain/usecases/get_accidents_by_organization_use_case.dart';
import '../../domain/usecases/get_accidents_details_use_case.dart';
import '../datasources/health_safety_remote_data_source.dart';

class HealthSafetyRepositoryImpl implements HealthSafetyRepository {
  const HealthSafetyRepositoryImpl(
      {required this.healthSafetyRemoteDataSource});

  final HealthSafetyRemoteDataSource healthSafetyRemoteDataSource;

  @override
  Future<Either<Failure, AuditComplianceSummaryEntity>> fetchAuditCompliance(
      FetchAuditComplianceUseCaseParams params) async {
    try {
      final result =
          await healthSafetyRemoteDataSource.fetchAuditCompliance(params);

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
  Future<Either<Failure, List<AuditFindingEntity>>> fetchAuditFindings(
      FetchAuditFindingsUseCaseParams params) async {
    try {
      final result =
          await healthSafetyRemoteDataSource.fetchAuditFindings(params);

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
  Future<Either<Failure, NearMissEntity>> fetchNearMiss(
      FetchNearMissUseCaseParams params) async {
    try {
      final result = await healthSafetyRemoteDataSource.fetchNearMiss(params);

      return Right(result);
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
  Future<Either<Failure, List<NearMissDetailEntity>>> fetchNearMissDetail(
      FetchNearMissDetailsUseCaseParams params) async {
    try {
      final result =
          await healthSafetyRemoteDataSource.fetchNearMissDetails(params);

      return Right(result);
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
      final result =
          await healthSafetyRemoteDataSource.getAccidentsByOrganization(params);

      return Right(result);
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
  Future<Either<Failure, List<AccidentsDetailEntity>>> getAccidentsDetails(
      GetAccidentsDetailsUseCaseParams params) async {
    try {
      final result =
          await healthSafetyRemoteDataSource.getAccidentsDetails(params);

      return Right(result);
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
