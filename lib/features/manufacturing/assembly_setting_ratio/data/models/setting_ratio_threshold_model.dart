import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/setting_ratio_threshold_entity.dart';

part 'setting_ratio_threshold_model.g.dart';

@JsonSerializable()
class SettingRatioThresholdModel {
  final String orgId;
  final String periodMonth;
  final String category;
  final String thresholdName;
  final String thresholdType;
  final double min;
  final double mid;
  final double max;

  SettingRatioThresholdModel({
    required this.orgId,
    required this.periodMonth,
    required this.category,
    required this.thresholdName,
    required this.thresholdType,
    required this.min,
    required this.mid,
    required this.max,
  });

  factory SettingRatioThresholdModel.fromJson(Map<String, dynamic> json) =>
      _$SettingRatioThresholdModelFromJson(json);

  Map<String, dynamic> toJson() => _$SettingRatioThresholdModelToJson(this);

  SettingRatioThresholdEntity toEntity() => SettingRatioThresholdEntity(
    orgId: orgId,
    periodMonth: periodMonth,
    category: category,
    thresholdName: thresholdName,
    thresholdType: thresholdType,
    min: min,
    mid: mid,
    max: max,
  );
}
