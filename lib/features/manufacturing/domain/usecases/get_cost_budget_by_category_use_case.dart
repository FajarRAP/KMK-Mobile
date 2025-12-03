import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/cost_budget_entity.dart';
import '../repositories/manufacturing_repository.dart';

class GetCostBudgetByCategoryUseCase
    implements
        UseCase<List<CostBudgetEntity>, GetCostBudgetByCategoryUseCaseParams> {
  GetCostBudgetByCategoryUseCase({required ManufacturingRepository repository})
      : _repository = repository;

  final ManufacturingRepository _repository;

  @override
  Future<Either<Failure, List<CostBudgetEntity>>> call(
      GetCostBudgetByCategoryUseCaseParams params) async {
    return await _repository.getCostBudgetByCategory(params);
  }
}

class GetCostBudgetByCategoryUseCaseParams extends BaseParams {
  GetCostBudgetByCategoryUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
    required this.category,
  });

  final String category;
}
