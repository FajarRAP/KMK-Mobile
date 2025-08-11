import 'package:dartz/dartz.dart';
import 'package:kmk/core/error/failure.dart';
import 'package:kmk/features/manufacturing/assembly_setting_ratio/domain/entities/setting_ratio_building_entity.dart';
import 'package:kmk/features/manufacturing/assembly_setting_ratio/domain/repositories/setting_ratio_repository.dart';

class SettingRatioRepositoryImpl extends SettingRatioRepository {
  @override
  Future<Either<Failure, List<SettingRatioBuildingEntity>>>
  getSettingRatioByBuilding(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
    String building,
  ) {
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, List<SettingRatioBuildingEntity>>>
  getSettingRatioByOrganizationId(String orgId) {
    throw UnimplementedError();
  }
}
