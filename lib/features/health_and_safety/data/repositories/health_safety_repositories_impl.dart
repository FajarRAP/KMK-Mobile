import 'package:dartz/dartz.dart';

import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../domain/entities/audit_compliance_summary_entity.dart';
import '../../domain/entities/audit_finding_entity.dart';
import '../../domain/entities/near_miss_entity.dart';
import '../../domain/entities/near_miss_by_org/near_miss_entity.dart';
import '../../domain/entities/near_miss_details/near_miss_detail_entity.dart';
import '../../domain/repositories/health_safety_repositories.dart';
import '../../domain/usecases/fetch_audit_compliance_use_case.dart';
import '../../domain/usecases/fetch_audit_compliance_use_case.dart';
import '../../domain/usecases/fetch_audit_findings_use_case.dart';
import '../../domain/usecases/fetch_hse_thresholds_by_threshold_name_use_case.dart';
import '../../domain/usecases/fetch_near_miss_details_use_case.dart';
import '../../domain/usecases/fetch_near_miss_use_case.dart';
import '../datasources/health_safety_remote_data_sources.dart';

class HealthSafetyRepositoriesImpl extends HealthSafetyRepositories {
  HealthSafetyRepositoriesImpl({required this.healthSafetyRemoteDataSources});

  final HealthSafetyRemoteDataSources healthSafetyRemoteDataSources;

  @override
  Future<Either<Failure, AuditComplianceSummaryEntity>> fetchAuditCompliance(
      FetchAuditComplianceUseCaseParams params) async {
    try {
      final result =
          await healthSafetyRemoteDataSources.fetchAuditCompliance(params);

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
          await healthSafetyRemoteDataSources.fetchAuditFindings(params);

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
      final result = await healthSafetyRemoteDataSources.fetchNearMiss(params);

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
      return Left(
        Failure(
          message: ie.message,
          code: ie.code,
        ),
      );
    }
  }

  @override
  Future<Either<Failure, List<NearMissDetailEntity>>> fetchNearMissDetail(
      FetchNearMissDetailsUseCaseParams params) async {
    try {
      final result =
          await healthSafetyRemoteDataSources.fetchNearMissDetails(params);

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
      return Left(
        Failure(
          message: ie.message,
          code: ie.code,
        ),
      );
    }
  }

  @override
  Future<Either<Failure, List<ThresholdEntity>>> fetchHseThresholds(
      FetchHseThresholdByThresholdsNameParams params) async {
    try {
      final result =
          await healthSafetyRemoteDataSources.fetchHseThresholds(params);

      return Right(result);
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
