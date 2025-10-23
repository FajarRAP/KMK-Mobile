import 'package:hive_ce/hive.dart';

import '../../domain/entities/cost_budget_entity.dart';

class CostBudgetModel extends CostBudgetEntity with HiveObjectMixin {
  CostBudgetModel({
    required super.type,
    required super.rate,
    required super.result,
    required super.plan,
  });

  factory CostBudgetModel.fromJson(Map<String, dynamic> json) {
    return CostBudgetModel(
      type: json['type'] as String? ?? '',
      rate: json['rate'] as String? ?? '',
      result: json['result'] as String? ?? '',
      plan: json['plan'] as String? ?? '',
    );
  }

  static List<CostBudgetModel> fromList(List data) {
    if (data.isEmpty) return [];

    return data.map((e) => CostBudgetModel.fromJson(e)).toList();
  }

  factory CostBudgetModel.fromEntity(CostBudgetEntity entity) {
    return CostBudgetModel(
      type: entity.type,
      rate: entity.rate,
      result: entity.result,
      plan: entity.plan,
    );
  }

  CostBudgetEntity toEntity() {
    return CostBudgetEntity(
      type: type,
      rate: rate,
      result: result,
      plan: plan,
    );
  }
}
