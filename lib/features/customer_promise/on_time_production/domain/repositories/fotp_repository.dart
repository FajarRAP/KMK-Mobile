import 'package:dartz/dartz.dart';

import '../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../core/error/failure.dart';
import '../../../../../core/params/params.dart';
import '../entities/fotp_by_org_entity.dart';

abstract class FotpRepository {
  Future<Either<Failure, List<FotpByOrgEntity>>> getFotpByOrg(
      GetDataByOrganizationParams params);
  Future<Either<Failure, List<ThresholdEntity>>> getConcpThresholds(
      ThresholdParams params);
}
