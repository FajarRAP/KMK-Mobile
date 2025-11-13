import 'package:equatable/equatable.dart';

class CostBudgetEntity extends Equatable {
  CostBudgetEntity({
    required this.type,
    required this.rate,
    required this.result,
    required this.plan,
  });

  factory CostBudgetEntity.empty(String type) {
    return CostBudgetEntity(
      type: type,
      rate: 'N/A',
      result: '-',
      plan: '-',
    );
  }

  final String type;
  final String rate;
  final String result;
  final String plan;

  @override
  List<Object?> get props => [type, rate, result, plan];
}
