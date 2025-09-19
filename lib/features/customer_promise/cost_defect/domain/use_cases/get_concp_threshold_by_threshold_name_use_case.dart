import 'package:dartz/dartz.dart';

import '../../../../../core/di/injections.dart';
import '../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../core/error/failure.dart';
import '../../../../../core/params/params.dart';
import '../../../../../core/usecase/usecase.dart';
import '../repositories/cost_defect_repository.dart';

class GetConcpThresholdByThresholdNameUseCase
    implements UseCase<ThresholdEntity, ThresholdParams> {
  @override
  Future<Either<Failure, ThresholdEntity>> call(ThresholdParams params) async {
    return await injection<CostDefectRepository>()
        .getConcpThresholdByThresholdName(params);
  }
}
