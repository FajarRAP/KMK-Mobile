import '../../domain/entities/production_building_entity.dart';

class ProductionBuildingModel extends ProductionBuildingEntity {
  ProductionBuildingModel({
    required super.building,
    required super.rate,
    required super.result,
    required super.plan,
  });

  factory ProductionBuildingModel.fromJson(Map<String, dynamic> json) {
    return ProductionBuildingModel(
      building: json['building'] as String,
      rate: json['rate'] as String,
      result: json['result'] as int,
      plan: json['plan'] as int,
    );
  }
}
