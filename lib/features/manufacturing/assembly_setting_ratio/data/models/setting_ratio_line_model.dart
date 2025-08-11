import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/setting_ratio_line_entity.dart';

part 'setting_ratio_line_model.g.dart';

@JsonSerializable()
class SettingRatioLineModel {
  final String line;
  final String rate;
  final double result;
  final double plan;

  SettingRatioLineModel({
    required this.line,
    required this.rate,
    required this.result,
    required this.plan,
  });

  factory SettingRatioLineModel.fromJson(Map<String, dynamic> json) =>
      _$SettingRatioLineModelFromJson(json);

  Map<String, dynamic> toJson() => _$SettingRatioLineModelToJson(this);

  SettingRatioLineEntity toEntity() => SettingRatioLineEntity(
    line: line,
    rate: rate,
    result: result,
    plan: plan,
  );
}
