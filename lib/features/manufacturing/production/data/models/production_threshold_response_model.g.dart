// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'production_threshold_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductionThresholdResponseModel _$ProductionThresholdResponseModelFromJson(
  Map<String, dynamic> json,
) => ProductionThresholdResponseModel(
  kind: json['kind'] as String,
  error: json['error'] as bool,
  message: json['message'] as String?,
  code: (json['code'] as num).toInt(),
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => ProductionThresholdModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ProductionThresholdResponseModelToJson(
  ProductionThresholdResponseModel instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'error': instance.error,
  'message': instance.message,
  'code': instance.code,
  'data': instance.data,
};
