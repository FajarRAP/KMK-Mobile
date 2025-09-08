// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setting_ratio_threshold_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SettingRatioThresholdResponseModel _$SettingRatioThresholdResponseModelFromJson(
  Map<String, dynamic> json,
) => SettingRatioThresholdResponseModel(
  kind: json['kind'] as String,
  error: json['error'] as bool,
  message: json['message'] as String?,
  code: (json['code'] as num).toInt(),
  data: (json['data'] as List<dynamic>?)
      ?.map(
        (e) => SettingRatioThresholdModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
);

Map<String, dynamic> _$SettingRatioThresholdResponseModelToJson(
  SettingRatioThresholdResponseModel instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'error': instance.error,
  'message': instance.message,
  'code': instance.code,
  'data': instance.data,
};
