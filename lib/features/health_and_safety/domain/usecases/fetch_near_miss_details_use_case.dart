import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/near_miss_details/near_miss_detail_entity.dart';
import '../repositories/health_safety_repository.dart';

class FetchNearMissDetailsUseCase
    implements
        UseCase<List<NearMissDetailsEntity>,
            FetchNearMissDetailsUseCaseParams> {
  FetchNearMissDetailsUseCase({required this.repository});

  final HealthSafetyRepository repository;

  @override
  Future<Either<Failure, List<NearMissDetailsEntity>>> call(
      FetchNearMissDetailsUseCaseParams params) async {
    return await repository.fetchNearMissDetails(params);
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
