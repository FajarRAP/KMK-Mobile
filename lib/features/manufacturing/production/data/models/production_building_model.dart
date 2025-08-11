import 'package:json_annotation/json_annotation.dart';
import 'package:kmk/features/manufacturing/production/domain/entities/production_building_entity.dart';

part 'production_building_model.g.dart';

@JsonSerializable()
class ProductionBuildingModel {
  final String building;
  final String rate;
  final double result;
  final double plan;

  ProductionBuildingModel({
    required this.building,
    required this.rate,
    required this.result,
    required this.plan,
  });

  factory ProductionBuildingModel.fromJson(Map<String, dynamic> json) =>
      _$ProductionBuildingModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductionBuildingModelToJson(this);

  ProductionBuildingEntity toEntity() => ProductionBuildingEntity(
    building: building,
    rate: rate,
    result: result,
    plan: plan,
  );
}
