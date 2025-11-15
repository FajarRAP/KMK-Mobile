import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/sustainability_entity.dart';
import '../repositories/customer_promise_repository.dart';

class FetchSustainabilityUseCase
    implements UseCase<SustainabilityEntity, FetchSustainabilityUseCaseParams> {
  const FetchSustainabilityUseCase({required this.repository});
  final CustomerPromiseRepository repository;

  @override
  Future<Either<Failure, SustainabilityEntity>> call(
      FetchSustainabilityUseCaseParams params) async {
    return await repository.fetchSustainability(params);
  }
}

class FetchSustainabilityUseCaseParams extends BaseParams {
  const FetchSustainabilityUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
  });
}
