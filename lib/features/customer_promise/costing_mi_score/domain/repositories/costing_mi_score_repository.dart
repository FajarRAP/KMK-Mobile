import 'package:dartz/dartz.dart';
import 'package:kmk/features/customer_promise/sustainability/domain/entities/threshold/threshold_entity.dart';

import '../../../../../core/error/failure.dart';
import '../../../../../core/params/params.dart';
import '../entities/costing_mi_score_entity.dart';

abstract class CostingMiScoreRepository {
  Future<Either<Failure, List<CostingMiScoreEntity>>> getMiScore(
    GetDataByOrganizationParams params,
  );
  Future<Either<Failure, List<ThresholdEntity>>> getCostingMiScoreThreshold(
    ThresholdParams params,
  );
}
