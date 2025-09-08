// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'production_by_organization_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductionByOrganizationResponseModel
_$ProductionByOrganizationResponseModelFromJson(Map<String, dynamic> json) =>
    ProductionByOrganizationResponseModel(
      kind: json['kind'] as String,
      error: json['error'] as bool,
      message: json['message'] as String?,
      code: (json['code'] as num).toInt(),
      data: (json['data'] as List<dynamic>?)
          ?.map(
            (e) => ProductionBuildingModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );

Map<String, dynamic> _$ProductionByOrganizationResponseModelToJson(
  ProductionByOrganizationResponseModel instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'error': instance.error,
  'message': instance.message,
  'code': instance.code,
  'data': instance.data,
};
