part of 'cost_budget_bloc.dart';

sealed class CostBudgetEvent extends Equatable {
  const CostBudgetEvent();

  @override
  List<Object> get props => [];
}

final class CostBudgetByOrganizationFetched extends CostBudgetEvent {
  final String startDate;
  final String endDate;
  final UserEntity userEntity;

  const CostBudgetByOrganizationFetched({
    required this.startDate,
    required this.endDate,
    required this.userEntity,
  });

  @override
  List<Object> get props => [startDate, endDate];
}

final class CostBudgetByCategoryFetched extends CostBudgetEvent {
  final String orgId;
  final String category;
  final String startDate;
  final String endDate;

  const CostBudgetByCategoryFetched({
    required this.orgId,
    required this.category,
    required this.startDate,
    required this.endDate,
  });

  @override
  List<Object> get props => [orgId, category, startDate, endDate];
}
