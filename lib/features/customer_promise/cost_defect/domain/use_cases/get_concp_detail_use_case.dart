import 'package:dartz/dartz.dart';

import '../../../../../core/di/injections.dart';
import '../../../../../core/error/failure.dart';
import '../../../../../core/params/params.dart';
import '../../../../../core/usecase/usecase.dart';
import '../entities/concp_detail/concp_detail_entity.dart';
import '../repositories/cost_defect_repository.dart';

class GetConcpDetailUseCase
    implements UseCase<ConcpDetailEntity, GetDataByOrganizationParams> {
  @override
  Future<Either<Failure, ConcpDetailEntity>> call(
      GetDataByOrganizationParams params) async {
    return await injection<CostDefectRepository>().getConcpDetails(params);
  }
}
