import '../../../../../core/enums/enums.dart';
import 'cost_budget_type_entity.dart';

class CostBudgetByOrganizationEntity {
  final ThresholdColor color;
  final List<CostBudgetTypeEntity> types;

  CostBudgetByOrganizationEntity({required this.color, required this.types});
}
