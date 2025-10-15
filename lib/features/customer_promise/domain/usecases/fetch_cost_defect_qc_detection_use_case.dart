import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/cost_defect_qc_detection_entity.dart';
import '../repositories/customer_promise_repository.dart';

class FetchCostDefectQcDetectionUseCase
    implements
        UseCase<CostDefectQcDetectionEntity,
            FetchCostDefectQcDetectionUseCaseParams> {
  FetchCostDefectQcDetectionUseCase(
      {required CustomerPromiseRepository repository})
      : _repository = repository;

  final CustomerPromiseRepository _repository;

  @override
  Future<Either<Failure, CostDefectQcDetectionEntity>> call(
      FetchCostDefectQcDetectionUseCaseParams params) async {
    return await _repository.fetchCostDefectQcDetection(params);
  }
}

class FetchCostDefectQcDetectionUseCaseParams extends BaseParams {
  FetchCostDefectQcDetectionUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
  });
}
