import 'package:dartz/dartz.dart';

import '../../../../../core/di/injections.dart';
import '../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../core/error/failure.dart';
import '../../../../../core/params/params.dart';
import '../../../../../core/usecase/usecase.dart';
import '../repositories/cost_defect_repository.dart';

class GetConcpThresholdsUseCase
    implements UseCase<List<ThresholdEntity>, ThresholdParams> {
  @override
  Future<Either<Failure, List<ThresholdEntity>>> call(
      ThresholdParams params) async {
    return await injection<CostDefectRepository>().getConcpThresholds(params);
  }
}
