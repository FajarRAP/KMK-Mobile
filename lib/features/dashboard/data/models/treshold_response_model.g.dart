// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'treshold_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TresholdResponseModel _$TresholdResponseModelFromJson(
  Map<String, dynamic> json,
) => TresholdResponseModel(
  kind: json['kind'] as String,
  error: json['error'] as bool,
  message: json['message'] as String?,
  code: (json['code'] as num).toInt(),
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => TresholdModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$TresholdResponseModelToJson(
  TresholdResponseModel instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'error': instance.error,
  'message': instance.message,
  'code': instance.code,
  'data': instance.data,
};
