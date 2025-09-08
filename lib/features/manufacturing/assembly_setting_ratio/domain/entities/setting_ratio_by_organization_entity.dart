import 'package:kmk/core/enums/enums.dart';
import 'package:kmk/features/manufacturing/assembly_setting_ratio/domain/entities/setting_ratio_building_entity.dart';

class SettingRatioByOrganizationEntity {
  final ThresholdColor color;
  final List<SettingRatioBuildingEntity> buildings;

  SettingRatioByOrganizationEntity({
    required this.color,
    required this.buildings,
  });
}
