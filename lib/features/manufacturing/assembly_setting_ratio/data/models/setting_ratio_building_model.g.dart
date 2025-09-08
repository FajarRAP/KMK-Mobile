// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setting_ratio_building_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SettingRatioBuildingModel _$SettingRatioBuildingModelFromJson(
  Map<String, dynamic> json,
) => SettingRatioBuildingModel(
  building: json['building'] as String,
  rate: json['rate'] as String,
  result: (json['result'] as num).toDouble(),
  plan: (json['plan'] as num).toDouble(),
);

Map<String, dynamic> _$SettingRatioBuildingModelToJson(
  SettingRatioBuildingModel instance,
) => <String, dynamic>{
  'building': instance.building,
  'rate': instance.rate,
  'result': instance.result,
  'plan': instance.plan,
};
