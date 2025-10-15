import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/cost_defect_details_entity.dart';
import '../repositories/customer_promise_repository.dart';

class FetchCostDefectDetailsUseCase
    implements
        UseCase<CostDefectDetailsEntity, FetchCostDefectDetailsUseCaseParams> {
  FetchCostDefectDetailsUseCase({required CustomerPromiseRepository repository})
      : _repository = repository;

  final CustomerPromiseRepository _repository;

  @override
  Future<Either<Failure, CostDefectDetailsEntity>> call(
      FetchCostDefectDetailsUseCaseParams params) async {
    return await _repository.fetchCostDefectDetails(params);
  }
}

class FetchCostDefectDetailsUseCaseParams extends BaseParams {
  FetchCostDefectDetailsUseCaseParams({
    required super.organizationId,
    required super.startDate, 
    required super.endDate,
  });
}
