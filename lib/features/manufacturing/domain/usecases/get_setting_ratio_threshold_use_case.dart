import 'package:dartz/dartz.dart';

import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/manufacturing_repository.dart';

class GetSettingRatioThresholdUseCase
    implements UseCase<ThresholdEntity, GetSettingRatioThresholdUseCaseParams> {
  GetSettingRatioThresholdUseCase({required this.repository});

  final ManufacturingRepository repository;

  @override
  Future<Either<Failure, ThresholdEntity>> call(
      GetSettingRatioThresholdUseCaseParams params) async {
    return await repository.getSettingRatioThreshold(params);
  }
}

class GetSettingRatioThresholdUseCaseParams extends BaseParams {
  GetSettingRatioThresholdUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
    required this.category,
  });

  final String category;
}
