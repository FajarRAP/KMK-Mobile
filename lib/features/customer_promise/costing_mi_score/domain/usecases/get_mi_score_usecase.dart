import 'package:dartz/dartz.dart';
import 'package:kmk/features/customer_promise/sustainability/domain/usecases/assign_color_usecase.dart';

import '../../../../../core/di/injections.dart';
import '../../../../../core/error/failure.dart';
import '../../../../../core/params/params.dart';
import '../entities/costing_mi_score_entity.dart';
import '../repositories/costing_mi_score_repository.dart';

class GetMiScoreUseCase {
  Future<Either<Failure, List<CostingMiScoreEntity>>> call(
    GetDataByOrganizationParams getDataByOrganizationParams,
    ThresholdParams thresholdParams,
  ) async {
    final costingMiScore = await injection<CostingMiScoreRepository>()
        .getMiScore(getDataByOrganizationParams);
    final threshold = await injection<CostingMiScoreRepository>()
        .getCostingMiScoreThreshold(thresholdParams);

    return costingMiScore.fold((l) => Left(l), (costingMiScores) {
      return threshold.fold((l) => Left(l), (thresholds) {
        final result = costingMiScores.map((costingMiScore) {
          final color = injection<AssignColorUseCase>().call(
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
