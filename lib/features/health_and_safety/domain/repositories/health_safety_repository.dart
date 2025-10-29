import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/accidents_by_organization/accidents_summary_entity.dart';
import '../entities/accidents_details/accidents_detail_entity.dart';
import '../entities/audit_compliance_detailed_entity.dart';
import '../entities/audit_compliance_summary_entity.dart';
import '../entities/audit_finding_entity.dart';
import '../entities/near_miss_by_org/near_miss_entity.dart';
import '../entities/near_miss_details/near_miss_detail_entity.dart';
import '../usecases/fetch_audit_compliance_details_use_case.dart';
import '../usecases/fetch_audit_compliance_use_case.dart';
import '../usecases/fetch_audit_findings_use_case.dart';
import '../usecases/fetch_near_miss_details_use_case.dart';
import '../usecases/fetch_near_miss_use_case.dart';
import '../usecases/get_accidents_by_organization_use_case.dart';
import '../usecases/get_accidents_details_use_case.dart';

abstract class HealthSafetyRepository {
  Future<Either<Failure, AuditComplianceSummaryEntity>> fetchAuditCompliance(
      FetchAuditComplianceUseCaseParams params);
  Future<Either<Failure, List<AuditFindingEntity>>> fetchAuditFindings(
      FetchAuditFindingsUseCaseParams params);
  Future<Either<Failure, List<AuditComplianceDetailedEntity>>>
      fetchAuditComplianceDetails(
          FetchAuditComplianceDetailsUseCaseParams params);
  Future<Either<Failure, NearMissEntity>> fetchNearMiss(
      FetchNearMissUseCaseParams params);
  Future<Either<Failure, List<NearMissDetailsEntity>>> fetchNearMissDetails(
      FetchNearMissDetailsUseCaseParams params);
  Future<Either<Failure, AccidentsSummaryEntity>> getAccidentsByOrganization(
      GetAccidentsByOrganizationUseCaseParams params);
  Future<Either<Failure, List<AccidentsDetailL2Entity>>> getAccidentsDetails(
      GetAccidentsDetailsUseCaseParams params);
}
