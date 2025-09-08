// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'production_building_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductionBuildingModel _$ProductionBuildingModelFromJson(
  Map<String, dynamic> json,
) => ProductionBuildingModel(
  building: json['building'] as String,
  rate: json['rate'] as String,
  result: (json['result'] as num).toDouble(),
  plan: (json['plan'] as num).toDouble(),
);

Map<String, dynamic> _$ProductionBuildingModelToJson(
  ProductionBuildingModel instance,
) => <String, dynamic>{
  'building': instance.building,
  'rate': instance.rate,
  'result': instance.result,
  'plan': instance.plan,
};
