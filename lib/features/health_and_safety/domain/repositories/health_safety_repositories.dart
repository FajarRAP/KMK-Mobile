import 'package:dartz/dartz.dart';

import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/error/failure.dart';
import '../entities/audit_compliance_summary_entity.dart';
import '../entities/audit_finding_entity.dart';
import '../entities/near_miss_entity.dart';
import '../usecases/fetch_audit_compliance_use_case.dart';
import '../usecases/fetch_audit_findings_use_case.dart';
import '../usecases/fetch_near_miss_use_case.dart';

abstract class HealthSafetyRepositories {
  Future<Either<Failure, AuditComplianceSummaryEntity>> fetchAuditCompliance(
      FetchAuditComplianceUseCaseParams params);
  Future<Either<Failure, List<AuditFindingEntity>>> fetchAuditFindings(
      FetchAuditFindingsUseCaseParams params);
  Future<Either<Failure, NearMissEntity>> fetchNearMiss(
      FetchNearMissUseCaseParams params);
  Future<Either<Failure, List<NearMissDetailEntity>>> fetchNearMissDetail(
      FetchNearMissDetailsUseCaseParams params);
  Future<Either<Failure, List<ThresholdEntity>>> fetchHseThresholds(
      FetchHseThresholdByThresholdsNameParams params);
}
