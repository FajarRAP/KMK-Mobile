// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setting_ratio_by_building_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SettingRatioByBuildingResponseModel
_$SettingRatioByBuildingResponseModelFromJson(Map<String, dynamic> json) =>
    SettingRatioByBuildingResponseModel(
      kind: json['kind'] as String,
      error: json['error'] as bool,
      message: json['message'] as String?,
      code: (json['code'] as num).toInt(),
      data: (json['data'] as List<dynamic>?)
          ?.map(
            (e) => SettingRatioLineModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );

Map<String, dynamic> _$SettingRatioByBuildingResponseModelToJson(
  SettingRatioByBuildingResponseModel instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'error': instance.error,
  'message': instance.message,
  'code': instance.code,
  'data': instance.data,
};
