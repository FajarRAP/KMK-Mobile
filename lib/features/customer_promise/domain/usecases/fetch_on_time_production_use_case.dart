import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/on_time_production_entity.dart';
import '../repositories/customer_promise_repository.dart';

class FetchOnTimeProductionUseCase
    implements
        UseCase<List<OnTimeProductionEntity>,
            FetchOnTimeProductionUseCaseParams> {
  FetchOnTimeProductionUseCase({required CustomerPromiseRepository repository})
      : _repository = repository;

  final CustomerPromiseRepository _repository;

  @override
  Future<Either<Failure, List<OnTimeProductionEntity>>> call(
      FetchOnTimeProductionUseCaseParams params) async {
    return await _repository.fetchOnTimeProduction(params);
  }
}

class FetchOnTimeProductionUseCaseParams extends BaseParams {
  FetchOnTimeProductionUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
  });
}
