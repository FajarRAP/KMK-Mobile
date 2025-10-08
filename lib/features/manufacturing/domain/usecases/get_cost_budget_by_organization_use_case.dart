import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/cost_budget_entity.dart';
import '../repositories/manufacturing_repository.dart';

class GetCostBudgetByOrganizationUseCase
    implements
        UseCase<List<CostBudgetEntity>,
            GetCostBudgetByOrganizationUseCaseParams> {
  GetCostBudgetByOrganizationUseCase(
      {required ManufacturingRepository repository})
      : _repository = repository;

  final ManufacturingRepository _repository;

  @override
  Future<Either<Failure, List<CostBudgetEntity>>> call(
      GetCostBudgetByOrganizationUseCaseParams params) async {
    return await _repository.getCostBudgetByOrganization(params);
  }
}

class GetCostBudgetByOrganizationUseCaseParams extends BaseParams {
  GetCostBudgetByOrganizationUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
  });
}
