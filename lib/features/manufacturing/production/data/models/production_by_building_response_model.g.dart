// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'production_by_building_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductionByBuildingResponseModel _$ProductionByBuildingResponseModelFromJson(
  Map<String, dynamic> json,
) => ProductionByBuildingResponseModel(
  kind: json['kind'] as String,
  error: json['error'] as bool,
  message: json['message'] as String?,
  code: (json['code'] as num).toInt(),
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => ProductionLineModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ProductionByBuildingResponseModelToJson(
  ProductionByBuildingResponseModel instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'error': instance.error,
  'message': instance.message,
  'code': instance.code,
  'data': instance.data,
};
