import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/accidents_details/accidents_detail_entity.dart';
import '../repositories/health_safety_repository.dart';

class GetAccidentsDetailsUseCase extends UseCase<List<AccidentsDetailL2Entity>,
    GetAccidentsDetailsUseCaseParams> {
  GetAccidentsDetailsUseCase({required HealthSafetyRepository repository})
      : _repository = repository;

  final HealthSafetyRepository _repository;

  @override
  Future<Either<Failure, List<AccidentsDetailL2Entity>>> call(
      GetAccidentsDetailsUseCaseParams params) async {
    return await _repository.getAccidentsDetails(params);
  }
}

class GetAccidentsDetailsUseCaseParams extends BaseParams {
  GetAccidentsDetailsUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
    required this.location,
  });

  final String location;
}
