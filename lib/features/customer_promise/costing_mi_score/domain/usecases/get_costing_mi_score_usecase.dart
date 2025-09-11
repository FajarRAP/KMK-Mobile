import 'package:dartz/dartz.dart';

import '../../../../../core/di/injections.dart';
import '../../../../../core/error/failure.dart';
import '../../../../../core/params/params.dart';
import '../entities/costing_mi_score_entity.dart';
import '../repositories/costing_mi_score_repository.dart';
import 'assign_costing_mi_score_color_usecase.dart';

class GetCostingMiScoreUseCase {
  Future<Either<Failure, List<CostingMiScoreEntity>>> call(
    GetDataByOrganizationParams getDataByOrganizationParams,
    ThresholdParams thresholdParams,
  ) async {
    final costingMiScore = await injection<CostingMiScoreRepository>()
        .getCostingMiScore(getDataByOrganizationParams);
    final threshold = await injection<CostingMiScoreRepository>()
        .getCostingMiScoreThreshold(thresholdParams);

    return costingMiScore.fold((failure) => Left(failure), (costingMiScores) {
      return threshold.fold((failure) => Left(failure), (thresholds) {
        final result = costingMiScores.map((costingMiScore) {
          final color = injection<AssignCostingMiScoreColorUsecase>().call(
            thresholds.first,
            costingMiScore.score,
          );
          return costingMiScore.copyWith(color: color);
        }).toList();
        return Right(result);
      });
    });
  }
}
