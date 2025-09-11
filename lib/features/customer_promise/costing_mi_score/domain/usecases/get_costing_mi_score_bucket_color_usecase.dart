import 'dart:developer';

import 'package:dartz/dartz.dart';

import '../../../../../core/di/injections.dart';
import '../../../../../core/error/failure.dart';
import '../../../../../core/params/params.dart';
import '../repositories/costing_mi_score_repository.dart';
import 'assign_costing_mi_score_color_usecase.dart';

class GetCostingMiScoreBucketColorUsecCase {
  Future<Either<Failure, String>> call(
    GetDataByOrganizationParams getDataByOrganizationParams,
    ThresholdParams thresholdParams,
  ) async {
    final costingMiScore = await injection<CostingMiScoreRepository>()
        .getCostingMiScore(getDataByOrganizationParams);
    final threshold = await injection<CostingMiScoreRepository>()
        .getCostingMiScoreThreshold(thresholdParams);

    return costingMiScore.fold((failure) => Left(failure), (costingMiScores) {
      return threshold.fold((failure) => Left(failure), (thresholds) {
        final finalScore = costingMiScores
            .map((e) => double.tryParse(e.finalScore) ?? 0)
            .fold(0.0, (sum, item) => sum + item);
        final color = injection<AssignCostingMiScoreColorUsecase>().call(
          thresholds.first,
          finalScore.toString(),
        );
        log('color: $color');
        return Right(color);
      });
    });
  }
}
