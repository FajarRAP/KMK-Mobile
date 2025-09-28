import 'package:dartz/dartz.dart';

import '../../error/failure.dart';
import '../../params/params.dart';
import '../../usecase/usecase.dart';
import '../entities/threshold_entity.dart';
import '../repositories/threshold_repository.dart';

class GetThresholdByCategoryUseCase
    implements
        UseCase<List<ThresholdEntity>, GetThresholdByCategoryUseCaseParams> {
  GetThresholdByCategoryUseCase(
      {required ThresholdRepository thresholdRepository})
      : _thresholdRepository = thresholdRepository;

  final ThresholdRepository _thresholdRepository;

  @override
  Future<Either<Failure, List<ThresholdEntity>>> call(
      GetThresholdByCategoryUseCaseParams params) async {
    return await _thresholdRepository.getThresholdByCategory(params);
  }
}

class GetThresholdByCategoryUseCaseParams extends BaseParams {
  GetThresholdByCategoryUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
    required this.category,
  });

  final String category;
}
