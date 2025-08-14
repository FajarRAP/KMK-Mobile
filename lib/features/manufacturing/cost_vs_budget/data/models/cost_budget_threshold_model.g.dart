// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cost_budget_threshold_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CostBudgetThresholdModel _$CostBudgetThresholdModelFromJson(
  Map<String, dynamic> json,
) => CostBudgetThresholdModel(
  orgId: json['orgId'] as String,
  periodMonth: json['periodMonth'] as String,
  category: json['category'] as String,
  thresholdName: json['thresholdName'] as String,
  thresholdType: json['thresholdType'] as String,
  min: (json['min'] as num).toDouble(),
  mid: (json['mid'] as num).toDouble(),
  max: (json['max'] as num).toDouble(),
);

Map<String, dynamic> _$CostBudgetThresholdModelToJson(
  CostBudgetThresholdModel instance,
) => <String, dynamic>{
  'orgId': instance.orgId,
  'periodMonth': instance.periodMonth,
  'category': instance.category,
  'thresholdName': instance.thresholdName,
  'thresholdType': instance.thresholdType,
  'min': instance.min,
  'mid': instance.mid,
  'max': instance.max,
};
