// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:kmk/core/enums/enums.dart';

class ProductionLineEntity {
  final String line;
  final String rate;
  final double result;
  final double plan;
  final ThresholdColor? color;

  ProductionLineEntity({
    required this.line,
    required this.rate,
    required this.result,
    required this.plan,
    this.color,
  });

  ProductionLineEntity copyWith({
    String? line,
    String? rate,
    double? result,
    double? plan,
    ThresholdColor? color,
  }) {
    return ProductionLineEntity(
      line: line ?? this.line,
      rate: rate ?? this.rate,
      result: result ?? this.result,
      plan: plan ?? this.plan,
      color: color ?? this.color,
    );
  }
}
