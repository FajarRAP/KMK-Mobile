import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/near_miss_details/near_miss_detail_entity.dart';
import '../repositories/health_safety_repositories.dart';

class FetchNearMissDetailsUseCase
    implements
        UseCase<List<NearMissDetailEntity>, FetchNearMissDetailsUseCaseParams> {
  FetchNearMissDetailsUseCase({required this.repositories});

  final HealthSafetyRepositories repositories;

  @override
  Future<Either<Failure, List<NearMissDetailEntity>>> call(
      FetchNearMissDetailsUseCaseParams params) async {
    return await repositories.fetchNearMissDetail(params);
  }
}

class FetchNearMissDetailsUseCaseParams extends BaseParams {
  const FetchNearMissDetailsUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
    required this.location,
  });

  final String location;
}
