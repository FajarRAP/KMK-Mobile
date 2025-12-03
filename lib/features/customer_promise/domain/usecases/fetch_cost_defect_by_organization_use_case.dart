import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/cost_defect_organization_entity.dart';
import '../repositories/customer_promise_repository.dart';

class FetchCostDefectByOrganizationUseCase
    implements
        UseCase<List<CostDefectOrganizationEntity>,
            FetchCostDefectByOrganizationUseCaseParams> {
  FetchCostDefectByOrganizationUseCase(
      {required CustomerPromiseRepository repository})
      : _repository = repository;

  final CustomerPromiseRepository _repository;

  @override
  Future<Either<Failure, List<CostDefectOrganizationEntity>>> call(
      FetchCostDefectByOrganizationUseCaseParams params) async {
    return await _repository.fetchCostDefectByOrganization(params);
  }
}

class FetchCostDefectByOrganizationUseCaseParams extends BaseParams {
  FetchCostDefectByOrganizationUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
  });
}
