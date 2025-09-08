import 'package:json_annotation/json_annotation.dart';

import 'cost_budget_type_model.dart';

part 'cost_budget_by_category_response_model.g.dart';

@JsonSerializable()
class CostBudgetByCategoryResponseModel {
  final String kind;
  final bool error;
  final String? message;
  final int code;
  final List<CostBudgetTypeModel>? data;

  CostBudgetByCategoryResponseModel({
    required this.kind,
    required this.error,
    required this.message,
    required this.code,
    required this.data,
  });

  factory CostBudgetByCategoryResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$CostBudgetByCategoryResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$CostBudgetByCategoryResponseModelToJson(this);
}
