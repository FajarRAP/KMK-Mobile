import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/production_by_building_entity.dart';
import '../repositories/manufacturing_repository.dart';

class GetProductionByBuildingUseCase
    implements
        UseCase<List<ProductionByBuildingEntity>,
            GetProductionByBuildingUseCaseParams> {
  GetProductionByBuildingUseCase(
      {required ManufacturingRepository manufacturingRepository})
      : _manufacturingRepository = manufacturingRepository;

  final ManufacturingRepository _manufacturingRepository;

  @override
  Future<Either<Failure, List<ProductionByBuildingEntity>>> call(
      GetProductionByBuildingUseCaseParams params) async {
    return await _manufacturingRepository.getProductionByBuilding(params);
  }
}

class GetProductionByBuildingUseCaseParams extends BaseParams {
  const GetProductionByBuildingUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
    required this.building,
  });

  final String building;
}
