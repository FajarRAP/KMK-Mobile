import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/audit_compliance_detailed_entity.dart';
import '../repositories/health_safety_repository.dart';

class FetchAuditComplianceDetailsUseCase
    implements
        UseCase<
          List<AuditComplianceDetailedEntity>,
          FetchAuditComplianceDetailsUseCaseParams
        > {
  const FetchAuditComplianceDetailsUseCase({required this.repository});

  final HealthSafetyRepository repository;

  @override
  Future<Either<Failure, List<AuditComplianceDetailedEntity>>> call(
    FetchAuditComplianceDetailsUseCaseParams params,
  ) async {
    return await repository.fetchAuditComplianceDetails(params);
  }
}

class FetchAuditComplianceDetailsUseCaseParams {
  const FetchAuditComplianceDetailsUseCaseParams({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
    required this.category,
    required this.indexName,
  });

  final String organizationId;
  final String category;
  final String indexName;
  final DateTime startDate;
  final DateTime endDate;
}
