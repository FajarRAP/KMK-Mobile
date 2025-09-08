import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/cost_budget_threshold_entity.dart';

part 'cost_budget_threshold_model.g.dart';

@JsonSerializable()
class CostBudgetThresholdModel {
  final String orgId;
  final String periodMonth;
  final String category;
  final String thresholdName;
  final String thresholdType;
  final double min;
  final double mid;
  final double max;

  CostBudgetThresholdModel({
    required this.orgId,
    required this.periodMonth,
    required this.category,
    required this.thresholdName,
    required this.thresholdType,
    required this.min,
    required this.mid,
    required this.max,
  });

  factory CostBudgetThresholdModel.fromJson(Map<String, dynamic> json) =>
      _$CostBudgetThresholdModelFromJson(json);

  Map<String, dynamic> toJson() => _$CostBudgetThresholdModelToJson(this);

  CostBudgetThresholdEntity toEntity() => CostBudgetThresholdEntity(
    orgId: orgId,
    periodMonth: periodMonth,
    category: category,
    thresholdName: thresholdName,
    thresholdType: thresholdType,
    min: min,
    mid: mid,
    max: max,
  );
}
