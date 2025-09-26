import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/near_miss_by_org/near_miss_entity.dart';
import '../repositories/health_safety_repositories.dart';

class FetchNearMissUseCase
    implements UseCase<NearMissEntity, FetchNearMissUseCaseParams> {
  const FetchNearMissUseCase({required this.repositories});

  final HealthSafetyRepositories repositories;

  @override
  Future<Either<Failure, NearMissEntity>> call(
      FetchNearMissUseCaseParams params) async {
    return await repositories.fetchNearMiss(params);
  }
}

class FetchNearMissUseCaseParams extends BaseParams {
  const FetchNearMissUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
  });
}
