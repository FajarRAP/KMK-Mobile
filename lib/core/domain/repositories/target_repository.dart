import 'package:dartz/dartz.dart';

import '../../error/failure.dart';
import '../entities/target_entity.dart';
import '../usecases/fetch_targets_use_case.dart';

abstract interface class TargetRepository {
  Future<Either<Failure, List<TargetEntity>>> fetchTargets(
      FetchTargetsUseCaseParams params);
}
