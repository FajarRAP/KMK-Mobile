import 'package:dartz/dartz.dart';

import '../../../../../core/error/failure.dart';
import '../../../../../core/params/params.dart';
import '../entities/costing_mi_score_entity.dart';
import '../entities/costing_mi_score_threshold_entity.dart';

abstract class CostingMiScoreRepository {
  Future<Either<Failure, List<CostingMiScoreEntity>>> getCostingMiScore(
    GetDataByOrganizationParams params,
  );
  Future<Either<Failure, List<CostingMiScoreThresholdEntity>>>
      getCostingMiScoreThreshold(
    ThresholdParams params,
  );
}
