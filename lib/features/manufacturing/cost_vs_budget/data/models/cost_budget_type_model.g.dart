// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cost_budget_type_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CostBudgetTypeModel _$CostBudgetTypeModelFromJson(Map<String, dynamic> json) =>
    CostBudgetTypeModel(
      type: json['type'] as String,
      rate: json['rate'] as String,
      result: json['result'] as String,
      plan: json['plan'] as String,
    );

Map<String, dynamic> _$CostBudgetTypeModelToJson(
  CostBudgetTypeModel instance,
) => <String, dynamic>{
  'type': instance.type,
  'rate': instance.rate,
  'result': instance.result,
  'plan': instance.plan,
};
