import 'package:json_annotation/json_annotation.dart';

import 'setting_ratio_building_model.dart';

part 'setting_ratio_by_organization_response_model.g.dart';

@JsonSerializable()
class SettingRatioByOrganizationResponseModel {
  final String kind;
  final bool error;
  final String? message;
  final int code;
  final List<SettingRatioBuildingModel>? data;

  SettingRatioByOrganizationResponseModel({
    required this.kind,
    required this.error,
    required this.message,
    required this.code,
    required this.data,
  });

  factory SettingRatioByOrganizationResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$SettingRatioByOrganizationResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$SettingRatioByOrganizationResponseModelToJson(this);
}
