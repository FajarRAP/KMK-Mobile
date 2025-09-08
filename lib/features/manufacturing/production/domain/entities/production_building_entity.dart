// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:kmk/core/enums/enums.dart';

class ProductionBuildingEntity {
  final String building;
  final String rate;
  final double result;
  final double plan;
  final ThresholdColor? color;

  ProductionBuildingEntity({
    required this.building,
    required this.rate,
    required this.result,
    required this.plan,
    this.color,
  });

  ProductionBuildingEntity copyWith({
    String? building,
    String? rate,
    double? result,
    double? plan,
    ThresholdColor? color,
  }) {
    return ProductionBuildingEntity(
      building: building ?? this.building,
      rate: rate ?? this.rate,
      result: result ?? this.result,
      plan: plan ?? this.plan,
      color: color ?? this.color,
    );
  }
}
