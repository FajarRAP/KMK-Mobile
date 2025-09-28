import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/production_by_organization_entity.dart';
import '../repositories/manufacturing_repository.dart';

class GetProductionByOrganizationUseCase
    implements
        UseCase<ProductionByOrganizationEntity,
            GetProductionByOrganizationUseCaseParams> {
  GetProductionByOrganizationUseCase(
      {required ManufacturingRepository manufacturingRepository})
      : _manufacturingRepository = manufacturingRepository;

  final ManufacturingRepository _manufacturingRepository;

  @override
  Future<Either<Failure, ProductionByOrganizationEntity>> call(
      GetProductionByOrganizationUseCaseParams params) async {
    return await _manufacturingRepository.getProductionByOrganization(params);
  }
}

class GetProductionByOrganizationUseCaseParams extends BaseParams {
  GetProductionByOrganizationUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
  });
}
