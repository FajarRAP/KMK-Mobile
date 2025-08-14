import 'package:kmk/core/enums/enums.dart';

class CostBudgetTypeEntity {
  final String type;
  final String rate;
  final String result;
  final String plan;
  final ThresholdColor? color;

  CostBudgetTypeEntity({
    required this.type,
    required this.rate,
    required this.result,
    required this.plan,
    this.color,
  });

  CostBudgetTypeEntity copyWith({
    String? type,
    String? rate,
    String? result,
    String? plan,
    ThresholdColor? color,
  }) {
    return CostBudgetTypeEntity(
      type: type ?? this.type,
      rate: rate ?? this.rate,
      result: result ?? this.result,
      plan: plan ?? this.plan,
      color: color ?? this.color,
    );
  }
}
