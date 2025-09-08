// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'treshold_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TresholdModel _$TresholdModelFromJson(Map<String, dynamic> json) =>
    TresholdModel(
      orgId: json['orgId'] as String,
      periodMonth: json['periodMonth'] as String,
      category: json['category'] as String,
      thresholdName: json['thresholdName'] as String,
      thresholdType: json['thresholdType'] as String,
      min: (json['min'] as num).toInt(),
      mid: (json['mid'] as num).toInt(),
      max: (json['max'] as num).toInt(),
    );

Map<String, dynamic> _$TresholdModelToJson(TresholdModel instance) =>
    <String, dynamic>{
      'orgId': instance.orgId,
      'periodMonth': instance.periodMonth,
      'category': instance.category,
      'thresholdName': instance.thresholdName,
      'thresholdType': instance.thresholdType,
      'min': instance.min,
      'mid': instance.mid,
      'max': instance.max,
    };
