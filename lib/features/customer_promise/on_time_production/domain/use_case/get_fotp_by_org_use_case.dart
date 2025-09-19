import 'package:dartz/dartz.dart';

import '../../../../../core/di/injections.dart';
import '../../../../../core/error/failure.dart';
import '../../../../../core/params/params.dart';
import '../../../../../core/usecase/usecase.dart';
import '../entities/fotp_by_org_entity.dart';
import '../repositories/fotp_repository.dart';

class GetFotpByOrgUseCase
    implements UseCase<List<FotpByOrgEntity>, GetDataByOrganizationParams> {
  @override
  Future<Either<Failure, List<FotpByOrgEntity>>> call(
      GetDataByOrganizationParams params) async {
    return await injection<FotpRepository>().getFotpByOrg(params);
  }
}
