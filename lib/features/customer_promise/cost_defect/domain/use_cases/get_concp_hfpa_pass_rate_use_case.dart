import 'package:dartz/dartz.dart';
import 'package:kmk/features/customer_promise/cost_defect/domain/entities/concp_hfpa_pass_rate/concp_hfpa_pass_rate_entity.dart';

import '../../../../../core/di/injections.dart';
import '../../../../../core/error/failure.dart';
import '../../../../../core/params/params.dart';
import '../../../../../core/usecase/usecase.dart';
import '../repositories/cost_defect_repository.dart';

class GetConcpHfpaPassRateUseCase
    implements UseCase<ConcpHfpaPassRateEntity, GetDataByOrganizationParams> {
  @override
  Future<Either<Failure, ConcpHfpaPassRateEntity>> call(
      GetDataByOrganizationParams params) async {
    return await injection<CostDefectRepository>().getConcpHfpaPassRate(params);
  }
}
