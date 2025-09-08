// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setting_ratio_by_organization_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SettingRatioByOrganizationResponseModel
_$SettingRatioByOrganizationResponseModelFromJson(Map<String, dynamic> json) =>
    SettingRatioByOrganizationResponseModel(
      kind: json['kind'] as String,
      error: json['error'] as bool,
      message: json['message'] as String?,
      code: (json['code'] as num).toInt(),
      data: (json['data'] as List<dynamic>?)
          ?.map(
            (e) =>
                SettingRatioBuildingModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );

Map<String, dynamic> _$SettingRatioByOrganizationResponseModelToJson(
  SettingRatioByOrganizationResponseModel instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'error': instance.error,
  'message': instance.message,
  'code': instance.code,
  'data': instance.data,
};
