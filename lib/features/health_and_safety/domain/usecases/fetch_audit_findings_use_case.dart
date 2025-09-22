import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/audit_finding_entity.dart';
import '../repositories/health_safety_repositories.dart';

class FetchAuditFindingsUseCase
    implements
        UseCase<List<AuditFindingEntity>, FetchAuditFindingsUseCaseParams> {
  const FetchAuditFindingsUseCase({required this.repositories});

  final HealthSafetyRepositories repositories;

  @override
  Future<Either<Failure, List<AuditFindingEntity>>> call(
      FetchAuditFindingsUseCaseParams params) async {
    return await repositories.fetchAuditFindings(params);
  }
}

class FetchAuditFindingsUseCaseParams extends BaseParams {
  const FetchAuditFindingsUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
  });
}
