import 'package:dartz/dartz.dart';
import 'package:kmk/features/customer_promise/sustainability/domain/entities/threshold/threshold_entity.dart';

import '../../../../../core/error/failure.dart';
import '../../../../../core/params/params.dart';
import '../entities/by_organization/sustainability_by_organization_entity.dart';

abstract class SustainabilityRepository {
  Future<Either<Failure, SustainabilityByOrganizationEntity>>
  getSustainabilityByOrganization(GetDataByOrganizationParams params);
  Future<Either<Failure, List<ThresholdEntity>>> getSustainabilityThreshold(
    ThresholdParams params,
  );
}
