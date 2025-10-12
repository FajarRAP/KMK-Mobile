import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/cost_defect_qc_accuracy_entity.dart';
import '../repositories/customer_promise_repository.dart';

class FetchCostDefectQcAccuracyUseCase
    implements
        UseCase<CostDefectQcAccuracyEntity,
            FetchCostDefectQcAccuracyUseCaseParams> {
  FetchCostDefectQcAccuracyUseCase(
      {required CustomerPromiseRepository repository})
      : _repository = repository;

  final CustomerPromiseRepository _repository;

  @override
  Future<Either<Failure, CostDefectQcAccuracyEntity>> call(
      FetchCostDefectQcAccuracyUseCaseParams params) async {
    return await _repository.fetchCostDefectQcAccuracy(params);
  }
}

class FetchCostDefectQcAccuracyUseCaseParams extends BaseParams {
  FetchCostDefectQcAccuracyUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
  });
}
