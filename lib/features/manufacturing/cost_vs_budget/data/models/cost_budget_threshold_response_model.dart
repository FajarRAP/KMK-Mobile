import 'package:json_annotation/json_annotation.dart';

import 'cost_budget_threshold_model.dart';

part 'cost_budget_threshold_response_model.g.dart';

@JsonSerializable()
class CostBudgetThresholdResponseModel {
  final String kind;
  final bool error;
  final String? message;
  final int code;
  final List<CostBudgetThresholdModel>? data;

  CostBudgetThresholdResponseModel({
    required this.kind,
    required this.error,
    required this.message,
    required this.code,
    required this.data,
  });

  factory CostBudgetThresholdResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$CostBudgetThresholdResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$CostBudgetThresholdResponseModelToJson(this);
}
