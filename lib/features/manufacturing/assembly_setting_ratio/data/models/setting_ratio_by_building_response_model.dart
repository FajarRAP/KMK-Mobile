import 'package:json_annotation/json_annotation.dart';

import 'setting_ratio_line_model.dart';

part 'setting_ratio_by_building_response_model.g.dart';

@JsonSerializable()
class SettingRatioByBuildingResponseModel {
  final String kind;
  final bool error;
  final String? message;
  final int code;
  final List<SettingRatioLineModel>? data;

  SettingRatioByBuildingResponseModel({
    required this.kind,
    required this.error,
    required this.message,
    required this.code,
    required this.data,
  });

  factory SettingRatioByBuildingResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$SettingRatioByBuildingResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$SettingRatioByBuildingResponseModelToJson(this);
}
