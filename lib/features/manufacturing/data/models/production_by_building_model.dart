import 'package:hive_ce/hive.dart';

import '../../domain/entities/production_by_building_entity.dart';

class ProductionByBuildingModel extends ProductionByBuildingEntity
    with HiveObjectMixin {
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

  factory ProductionByBuildingModel.fromEntity(
      ProductionByBuildingEntity entity) {
    return ProductionByBuildingModel(
      line: entity.line,
      rate: entity.rate,
      result: entity.result,
      plan: entity.plan,
    );
  }

  ProductionByBuildingEntity toEntity() {
    return ProductionByBuildingEntity(
      line: line,
      rate: rate,
      result: result,
      plan: plan,
    );
  }
}
