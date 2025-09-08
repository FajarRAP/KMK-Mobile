import 'package:json_annotation/json_annotation.dart';
import 'package:kmk/features/manufacturing/cost_vs_budget/domain/entities/cost_budget_type_entity.dart';

part 'cost_budget_type_model.g.dart';

@JsonSerializable()
class CostBudgetTypeModel {
  final String type;
  final String rate;
  final String result;
  final String plan;

  CostBudgetTypeModel({
    required this.type,
    required this.rate,
    required this.result,
    required this.plan,
  });

  factory CostBudgetTypeModel.fromJson(Map<String, dynamic> json) =>
      _$CostBudgetTypeModelFromJson(json);

  Map<String, dynamic> toJson() => _$CostBudgetTypeModelToJson(this);

  CostBudgetTypeEntity toEntity() =>
      CostBudgetTypeEntity(type: type, rate: rate, result: result, plan: plan);
}
