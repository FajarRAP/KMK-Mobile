import 'package:dartz/dartz.dart';
import 'package:kmk/core/error/failure.dart';
import 'package:kmk/features/manufacturing/assembly_setting_ratio/domain/entities/setting_ratio_building_entity.dart';
import 'package:kmk/features/manufacturing/assembly_setting_ratio/domain/repositories/setting_ratio_repository.dart';

class GetSettingRatioByOrganizationId {
  final SettingRatioRepository settingRatioRepository;

  GetSettingRatioByOrganizationId({required this.settingRatioRepository});

  Future<Either<Failure, List<SettingRatioBuildingEntity>>> call(
    String orgId,
  ) async {
    return await settingRatioRepository.getSettingRatioByOrganizationId(orgId);
  }
}
