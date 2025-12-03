import 'package:hive_ce_flutter/hive_flutter.dart';

import '../../domain/entities/production_building_entity.dart';

class ProductionBuildingModel extends ProductionBuildingEntity
    with HiveObjectMixin {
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

  factory ProductionBuildingModel.fromEntity(ProductionBuildingEntity entity) {
    return ProductionBuildingModel(
      building: entity.building,
      rate: entity.rate,
      result: entity.result,
      plan: entity.plan,
    );
  }
}
