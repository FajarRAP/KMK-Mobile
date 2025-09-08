// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sustainability_by_organization_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SustainabilityByOrganizationResponseModel
_$SustainabilityByOrganizationResponseModelFromJson(
  Map<String, dynamic> json,
) => SustainabilityByOrganizationResponseModel(
  kind: json['kind'] as String,
  error: json['error'] as bool,
  message: json['message'] as String,
  code: (json['code'] as num).toInt(),
  data: json['data'] == null
      ? null
      : SustainabilityByOrganizationModel.fromJson(
          json['data'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$SustainabilityByOrganizationResponseModelToJson(
  SustainabilityByOrganizationResponseModel instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'error': instance.error,
  'message': instance.message,
  'code': instance.code,
  'data': instance.data?.toJson(),
};
