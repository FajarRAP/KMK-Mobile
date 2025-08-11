import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/setting_ratio_building_entity.dart';

part 'setting_ratio_building_model.g.dart';

@JsonSerializable()
class SettingRatioBuildingModel {
  final String building;
  final String rate;
  final double result;
  final double plan;

  SettingRatioBuildingModel({
    required this.building,
    required this.rate,
    required this.result,
    required this.plan,
  });

  factory SettingRatioBuildingModel.fromJson(Map<String, dynamic> json) =>
      _$SettingRatioBuildingModelFromJson(json);

  Map<String, dynamic> toJson() => _$SettingRatioBuildingModelToJson(this);

  SettingRatioBuildingEntity toEntity() => SettingRatioBuildingEntity(
    building: building,
    rate: rate,
    result: result,
    plan: plan,
  );
}
