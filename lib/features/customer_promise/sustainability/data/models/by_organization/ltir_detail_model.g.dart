// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ltir_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LtirDetailModel _$LtirDetailModelFromJson(Map<String, dynamic> json) =>
    LtirDetailModel(
      total: json['total'] as String,
      medium: json['medium'] as String,
      serious: json['serious'] as String,
      totalWorkingHours: json['totalworkinghours'] as String,
    );

Map<String, dynamic> _$LtirDetailModelToJson(LtirDetailModel instance) =>
    <String, dynamic>{
      'total': instance.total,
      'medium': instance.medium,
      'serious': instance.serious,
      'totalworkinghours': instance.totalWorkingHours,
    };
