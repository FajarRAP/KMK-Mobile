import 'package:hive_ce_flutter/hive_flutter.dart';

import '../../domain/entities/setting_ratio_by_building_entity.dart';

class SettingRatioByBuildingModel extends SettingRatioByBuildingEntity
    with HiveObjectMixin {
  SettingRatioByBuildingModel({
    required super.line,
    required super.rate,
    required super.result,
    required super.plan,
  });

  factory SettingRatioByBuildingModel.fromMap(Map<String, dynamic> map) {
    return SettingRatioByBuildingModel(
      line: map['line'] as String? ?? '',
      rate: map['rate'] as String? ?? '',
      result: (map['result'] as num? ?? 0.0).toDouble(),
      plan: (map['plan'] as int? ?? 0.0).toDouble(),
    );
  }

  factory SettingRatioByBuildingModel.fromEntity(
      SettingRatioByBuildingEntity entity) {
    return SettingRatioByBuildingModel(
      line: entity.line,
      rate: entity.rate,
      result: entity.result,
      plan: entity.plan,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'line': line,
      'rate': rate,
      'result': result,
      'plan': plan,
    };
  }

  SettingRatioByBuildingEntity toEntity() {
    return SettingRatioByBuildingEntity(
      line: line,
      rate: rate,
      result: result,
      plan: plan,
    );
  }
}
