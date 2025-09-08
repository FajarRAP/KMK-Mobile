import 'package:dartz/dartz.dart';

import '../../../../../core/error/failure.dart';
import '../entities/setting_ratio_building_entity.dart';
import '../entities/setting_ratio_line_entity.dart';
import '../entities/setting_ratio_threshold_entity.dart';

abstract class SettingRatioRepository {
  Future<Either<Failure, List<SettingRatioBuildingEntity>>>
  getSettingRatioByOrganization(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
  );
  Future<Either<Failure, List<SettingRatioLineEntity>>>
  getSettingRatioByBuilding(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String building,
  );
  Future<Either<Failure, SettingRatioThresholdEntity>> getSettingRatioThreshold(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String category,
  );
}
