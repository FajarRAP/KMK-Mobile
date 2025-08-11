import 'package:json_annotation/json_annotation.dart';

import 'setting_ratio_threshold_model.dart';

part 'setting_ratio_threshold_response_model.g.dart';

@JsonSerializable()
class SettingRatioThresholdResponseModel {
  final String kind;
  final bool error;
  final String? message;
  final int code;
  final List<SettingRatioThresholdModel>? data;

  SettingRatioThresholdResponseModel({
    required this.kind,
    required this.error,
    required this.message,
    required this.code,
    required this.data,
  });

  factory SettingRatioThresholdResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$SettingRatioThresholdResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$SettingRatioThresholdResponseModelToJson(this);
}
