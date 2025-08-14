part of 'cost_budget_bloc.dart';

sealed class CostBudgetState extends Equatable {
  const CostBudgetState();

  @override
  List<Object> get props => [];
}

final class CostBudgetInitial extends CostBudgetState {}

// State for load setting ratio by organization
final class CostBudgetByOrganizationLoading extends CostBudgetState {}

final class CostBudgetByOrganizationSuccess extends CostBudgetState {
  final String orgId;
  final CostBudgetByOrganizationEntity costBudgetByOrganization;

  const CostBudgetByOrganizationSuccess({
    required this.orgId,
    required this.costBudgetByOrganization,
  });

  @override
  List<Object> get props => [orgId, costBudgetByOrganization];
}

final class CostBudgetByOrganizationFailure extends CostBudgetState {
  final String errorMessage;

  const CostBudgetByOrganizationFailure({required this.errorMessage});

  @override
  List<Object> get props => [errorMessage];
}

// State for load setting ratio by category
final class CostBudgetByCategoryLoading extends CostBudgetState {}

final class CostBudgetByCategorySuccess extends CostBudgetState {
  final CostBudgetByCategoryEntity costBudgetByCategory;

  const CostBudgetByCategorySuccess({required this.costBudgetByCategory});

  @override
  List<Object> get props => [costBudgetByCategory];
}

final class CostBudgetByCategoryFailure extends CostBudgetState {
  final String errorMessage;

  const CostBudgetByCategoryFailure({required this.errorMessage});

  @override
  List<Object> get props => [errorMessage];
}
