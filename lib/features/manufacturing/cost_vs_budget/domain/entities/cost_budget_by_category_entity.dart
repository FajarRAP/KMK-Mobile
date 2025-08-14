import '../../../../../core/enums/enums.dart';
import 'cost_budget_type_entity.dart';

class CostBudgetByCategoryEntity {
  final ThresholdColor color;
  final List<CostBudgetTypeEntity> types;

  CostBudgetByCategoryEntity({required this.color, required this.types});
}
