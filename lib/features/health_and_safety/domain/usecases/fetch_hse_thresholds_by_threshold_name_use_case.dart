import 'package:dartz/dartz.dart';

import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/health_safety_repositories.dart';

class FetchHseThresholdsByThresholdNameUseCase
    implements
        UseCase<ThresholdEntity, FetchHseThresholdByThresholdsNameParams> {
  FetchHseThresholdsByThresholdNameUseCase({required this.repositories});

  final HealthSafetyRepositories repositories;

  @override
  Future<Either<Failure, ThresholdEntity>> call(
      FetchHseThresholdByThresholdsNameParams params) async {
    final resultEither = await repositories.fetchHseThresholds(params);

    return resultEither.fold(
      (failure) => Left(failure),
      (hseThresholds) => Right(hseThresholds.singleWhere(
        (hseThreshold) => hseThreshold.thresholdName == params.thresholdName,
      )),
    );
  }
}

class FetchHseThresholdByThresholdsNameParams extends BaseParams {
  const FetchHseThresholdByThresholdsNameParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
    required this.category,
    required this.thresholdName,
  });

  final String category;
  final String thresholdName;
}
