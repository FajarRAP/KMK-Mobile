part of 'cost_budget_bloc.dart';

sealed class CostBudgetEvent extends Equatable {
  const CostBudgetEvent();

  @override
  List<Object> get props => [];
}

final class CostBudgetByOrganizationFetched extends CostBudgetEvent {
  const CostBudgetByOrganizationFetched({
    required this.startDate,
    required this.endDate,
    required this.user,
  });

  CostBudgetByOrganizationFetched copyWith({
    String? startDate,
    String? endDate,
    UserEntity? user,
  }) {
    return CostBudgetByOrganizationFetched(
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      user: user ?? this.user,
    );
  }

  final String startDate;
  final String endDate;
  final UserEntity user;

  @override
  List<Object> get props => [startDate, endDate];
}

final class CostBudgetByCategoryFetched extends CostBudgetEvent {
  const CostBudgetByCategoryFetched({
    required this.orgId,
    required this.category,
    required this.startDate,
    required this.endDate,
  });

  CostBudgetByCategoryFetched copyWith({
    String? orgId,
    String? category,
    String? startDate,
    String? endDate,
  }) {
    return CostBudgetByCategoryFetched(
      orgId: orgId ?? this.orgId,
      category: category ?? this.category,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  final String orgId;
  final String category;
  final String startDate;
  final String endDate;

  @override
  List<Object> get props => [orgId, category, startDate, endDate];
}
