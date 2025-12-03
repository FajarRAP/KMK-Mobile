import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/costing_mi_score_entity.dart';
import '../repositories/customer_promise_repository.dart';

class FetchCostingMiScoreUseCase
    implements
        UseCase<List<CostingMiScoreEntity>, FetchCostingMiScoreUseCaseParams> {
  FetchCostingMiScoreUseCase({required CustomerPromiseRepository repository})
      : _repository = repository;

  final CustomerPromiseRepository _repository;

  @override
  Future<Either<Failure, List<CostingMiScoreEntity>>> call(
      FetchCostingMiScoreUseCaseParams params) async {
    return await _repository.fetchCostingMiScore(params);
  }
}

class FetchCostingMiScoreUseCaseParams extends BaseParams {
  FetchCostingMiScoreUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
  });
}
