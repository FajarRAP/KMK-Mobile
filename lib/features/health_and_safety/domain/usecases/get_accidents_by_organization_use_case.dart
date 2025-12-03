import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/accidents_by_organization/accidents_summary_entity.dart';
import '../repositories/health_safety_repository.dart';

class GetAccidentsByOrganizationUseCase extends UseCase<AccidentsSummaryEntity,
    GetAccidentsByOrganizationUseCaseParams> {
  GetAccidentsByOrganizationUseCase(
      {required HealthSafetyRepository repository})
      : _repository = repository;

  final HealthSafetyRepository _repository;

  @override
  Future<Either<Failure, AccidentsSummaryEntity>> call(
      GetAccidentsByOrganizationUseCaseParams params) async {
    return await _repository.getAccidentsByOrganization(params);
  }
}

class GetAccidentsByOrganizationUseCaseParams extends BaseParams {
  GetAccidentsByOrganizationUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
  });
}
