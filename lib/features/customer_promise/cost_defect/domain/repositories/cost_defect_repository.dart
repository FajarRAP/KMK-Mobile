import 'package:dartz/dartz.dart';

import '../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../core/error/failure.dart';
import '../../../../../core/params/params.dart';
import '../entities/concp_by_org/concp_by_org_entity.dart';
import '../entities/concp_detail/concp_detail_entity.dart';
import '../entities/concp_hfpa_pass_rate/concp_hfpa_pass_rate_entity.dart';
import '../entities/concp_qc_data_accuracy/concp_qc_data_accuracy_entity.dart';

abstract class CostDefectRepository {
  Future<Either<Failure, List<ConcpByOrgEntity>>> getConcpByOrganization(
      GetDataByOrganizationParams params);
  Future<Either<Failure, ConcpDetailEntity>> getConcpDetails(
      GetDataByOrganizationParams params);
  Future<Either<Failure, ConcpHfpaPassRateEntity>> getConcpHfpaPassRate(
      GetDataByOrganizationParams params);
  Future<Either<Failure, ConcpQcDataAccuracyEntity>> getConcpQcAccuracy(
      GetDataByOrganizationParams params);
  Future<Either<Failure, List<ThresholdEntity>>> getConcpThresholds(
      ThresholdParams params);
  Future<Either<Failure, ThresholdEntity>> getConcpThresholdByThresholdName(
      ThresholdParams params);
}
