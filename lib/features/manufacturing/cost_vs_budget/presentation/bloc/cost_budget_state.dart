part of 'cost_budget_bloc.dart';

sealed class CostBudgetState extends Equatable {
  const CostBudgetState();
  
  @override
  List<Object> get props => [];
}

final class CostBudgetInitial extends CostBudgetState {}
