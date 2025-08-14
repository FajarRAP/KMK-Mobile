// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cost_budget_by_category_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CostBudgetByCategoryResponseModel _$CostBudgetByCategoryResponseModelFromJson(
  Map<String, dynamic> json,
) => CostBudgetByCategoryResponseModel(
  kind: json['kind'] as String,
  error: json['error'] as bool,
  message: json['message'] as String?,
  code: (json['code'] as num).toInt(),
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => CostBudgetTypeModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CostBudgetByCategoryResponseModelToJson(
  CostBudgetByCategoryResponseModel instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'error': instance.error,
  'message': instance.message,
  'code': instance.code,
  'data': instance.data,
};
