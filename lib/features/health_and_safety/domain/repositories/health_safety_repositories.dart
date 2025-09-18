import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/near_miss_entity.dart';
import '../usecases/fetch_near_miss_use_case.dart';

abstract class HealthSafetyRepositories {
  Future<Either<Failure, NearMissEntity>> fetchNearMiss(
      FetchNearMissUseCaseParams params);
}
