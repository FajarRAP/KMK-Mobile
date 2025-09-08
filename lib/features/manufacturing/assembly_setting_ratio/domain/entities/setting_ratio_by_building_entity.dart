import 'package:kmk/core/enums/enums.dart';
import 'package:kmk/features/manufacturing/assembly_setting_ratio/domain/entities/setting_ratio_line_entity.dart';

class SettingRatioByBuildingEntity {
  final ThresholdColor color;
  final List<SettingRatioLineEntity> lines;

  SettingRatioByBuildingEntity({required this.color, required this.lines});
}
