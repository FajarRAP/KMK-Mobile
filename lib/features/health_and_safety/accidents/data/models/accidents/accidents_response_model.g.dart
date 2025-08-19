// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'accidents_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccidentsResponseModel _$AccidentsResponseModelFromJson(
  Map<String, dynamic> json,
) => AccidentsResponseModel(
  kind: json['kind'] as String?,
  error: json['error'] as bool?,
  message: json['message'] as String?,
  code: (json['code'] as num?)?.toInt(),
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => AccidentsDataModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$AccidentsResponseModelToJson(
  AccidentsResponseModel instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'error': instance.error,
  'message': instance.message,
  'code': instance.code,
  'data': instance.data,
};
