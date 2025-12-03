import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/setting_ratio_by_building_entity.dart';
import '../repositories/manufacturing_repository.dart';

class GetSettingRatioByBuildingUseCase extends UseCase<
    List<SettingRatioByBuildingEntity>,
    GetSettingRatioByBuildingUseCaseParams> {
  GetSettingRatioByBuildingUseCase({required this.repository});

  final ManufacturingRepository repository;

  @override
  Future<Either<Failure, List<SettingRatioByBuildingEntity>>> call(
      GetSettingRatioByBuildingUseCaseParams params) {
    return repository.getSettingRatioByBuilding(params);
  }
}

class GetSettingRatioByBuildingUseCaseParams extends BaseParams {
  GetSettingRatioByBuildingUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
    required this.building,
  });

  final String building;
}
