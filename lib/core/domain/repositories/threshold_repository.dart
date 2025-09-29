import 'package:dartz/dartz.dart';

import '../../error/failure.dart';
import '../entities/threshold_entity.dart';
import '../usecases/get_threshold_by_category_use_case.dart';

abstract class ThresholdRepository {
  Future<Either<Failure, List<ThresholdEntity>>> getThresholdByCategory(
      GetThresholdByCategoryUseCaseParams params);
}
