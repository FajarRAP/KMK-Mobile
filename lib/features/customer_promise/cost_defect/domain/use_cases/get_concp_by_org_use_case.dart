import 'package:dartz/dartz.dart';

import '../../../../../core/di/injections.dart';
import '../../../../../core/error/failure.dart';
import '../../../../../core/params/params.dart';
import '../../../../../core/usecase/usecase.dart';
import '../entities/concp_by_org/concp_by_org_entity.dart';
import '../repositories/cost_defect_repository.dart';

class GetConcpByOrgUseCase
    implements UseCase<List<ConcpByOrgEntity>, GetDataByOrganizationParams> {
  @override
  Future<Either<Failure, List<ConcpByOrgEntity>>> call(
      GetDataByOrganizationParams params) async {
    return await injection<CostDefectRepository>()
        .getConcpByOrganization(params);
  }
}
