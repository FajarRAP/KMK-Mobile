import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/audit_compliance_summary_entity.dart';
import '../repositories/health_safety_repositories.dart';

class FetchAuditComplianceUseCase
    implements
        UseCase<AuditComplianceSummaryEntity,
            FetchAuditComplianceUseCaseParams> {
  const FetchAuditComplianceUseCase({required this.repositories});

  final HealthSafetyRepositories repositories;

  @override
  Future<Either<Failure, AuditComplianceSummaryEntity>> call(
      FetchAuditComplianceUseCaseParams params) async {
    return await repositories.fetchAuditCompliance(params);
  }
}

class FetchAuditComplianceUseCaseParams extends BaseParams {
  const FetchAuditComplianceUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
  });
}
