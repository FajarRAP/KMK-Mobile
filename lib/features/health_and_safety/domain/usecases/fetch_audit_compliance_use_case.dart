import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/audit_compliance_summary_entity.dart';
import '../repositories/health_safety_repository.dart';

class FetchAuditComplianceUseCase
    implements
        UseCase<AuditComplianceSummaryEntity,
            FetchAuditComplianceUseCaseParams> {
  const FetchAuditComplianceUseCase({required this.repository});

  final HealthSafetyRepository repository;

  @override
  Future<Either<Failure, AuditComplianceSummaryEntity>> call(
      FetchAuditComplianceUseCaseParams params) async {
    return await repository.fetchAuditCompliance(params);
  }
}

class FetchAuditComplianceUseCaseParams extends BaseParams {
  const FetchAuditComplianceUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
  });
}
