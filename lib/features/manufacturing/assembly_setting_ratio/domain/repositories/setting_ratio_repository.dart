import 'package:dartz/dartz.dart';
import 'package:kmk/core/error/failure.dart';
import 'package:kmk/features/manufacturing/assembly_setting_ratio/domain/entities/setting_ratio_building_entity.dart';

abstract class SettingRatioRepository {
  Future<Either<Failure, List<SettingRatioBuildingEntity>>>
  getSettingRatioByOrganizationId(String orgId);
  Future<Either<Failure, List<SettingRatioBuildingEntity>>>
  getSettingRatioByBuilding(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String building,
  );
}
