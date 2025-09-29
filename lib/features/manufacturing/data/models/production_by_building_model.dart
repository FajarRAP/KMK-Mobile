import '../../domain/entities/production_by_building_entity.dart';

class ProductionByBuildingModel extends ProductionByBuildingEntity {
  ProductionByBuildingModel({
    required super.line,
    required super.rate,
    required super.result,
    required super.plan,
  });

  factory ProductionByBuildingModel.fromJson(Map<String, dynamic> json) {
    return ProductionByBuildingModel(
      line: json['line'] as String,
      rate: json['rate'] as String,
      result: json['result'] as int,
      plan: json['plan'] as int,
    );
  }

  @override
  String toString() => 'ProductionByBuildingModel(rate: $rate, plan: $plan)';
}
