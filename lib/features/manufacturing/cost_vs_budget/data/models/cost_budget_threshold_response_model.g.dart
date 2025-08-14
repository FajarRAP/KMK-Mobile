// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cost_budget_threshold_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CostBudgetThresholdResponseModel _$CostBudgetThresholdResponseModelFromJson(
  Map<String, dynamic> json,
) => CostBudgetThresholdResponseModel(
  kind: json['kind'] as String,
  error: json['error'] as bool,
  message: json['message'] as String?,
  code: (json['code'] as num).toInt(),
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => CostBudgetThresholdModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CostBudgetThresholdResponseModelToJson(
  CostBudgetThresholdResponseModel instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'error': instance.error,
  'message': instance.message,
  'code': instance.code,
  'data': instance.data,
};
