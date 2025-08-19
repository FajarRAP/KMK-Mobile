// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'accidents_threshold_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccidentsThresholdDataModel _$AccidentsThresholdDataModelFromJson(
  Map<String, dynamic> json,
) => AccidentsThresholdDataModel(
  orgId: json['orgId'] as String?,
  periodMonth: json['periodMonth'] as String?,
  category: json['category'] as String?,
  thresholdName: json['thresholdName'] as String?,
  thresholdType: json['thresholdType'] as String?,
  min: (json['min'] as num?)?.toInt(),
  mid: (json['mid'] as num?)?.toInt(),
  max: (json['max'] as num?)?.toInt(),
);

Map<String, dynamic> _$AccidentsThresholdDataModelToJson(
  AccidentsThresholdDataModel instance,
) => <String, dynamic>{
  'orgId': instance.orgId,
  'periodMonth': instance.periodMonth,
  'category': instance.category,
  'thresholdName': instance.thresholdName,
  'thresholdType': instance.thresholdType,
  'min': instance.min,
  'mid': instance.mid,
  'max': instance.max,
};
