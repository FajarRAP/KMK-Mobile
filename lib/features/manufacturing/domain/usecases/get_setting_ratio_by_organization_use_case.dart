import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/setting_ratio_by_organization_entity.dart';
import '../repositories/manufacturing_repository.dart';

class GetSettingRatioByOrganizationUseCase
    implements
        UseCase<SettingRatioByOrganizationEntity,
            GetSettingRatioByOrganizationUseCaseParams> {
  GetSettingRatioByOrganizationUseCase({required this.repository});

  final ManufacturingRepository repository;

  @override
  Future<Either<Failure, SettingRatioByOrganizationEntity>> call(
      GetSettingRatioByOrganizationUseCaseParams params) async {
    return await repository.getSettingRatioByOrganization(params);
  }
}

class GetSettingRatioByOrganizationUseCaseParams extends BaseParams {
  GetSettingRatioByOrganizationUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
  });
}
