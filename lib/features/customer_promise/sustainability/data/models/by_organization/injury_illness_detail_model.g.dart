// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'injury_illness_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InjuryIllnessDetailModel _$InjuryIllnessDetailModelFromJson(
  Map<String, dynamic> json,
) => InjuryIllnessDetailModel(
  total: json['total'] as String,
  minor: json['minor'] as String,
  medium: json['medium'] as String,
  serious: json['serious'] as String,
  totalEmployee: json['totalemployee'] as String,
);

Map<String, dynamic> _$InjuryIllnessDetailModelToJson(
  InjuryIllnessDetailModel instance,
) => <String, dynamic>{
  'total': instance.total,
  'minor': instance.minor,
  'medium': instance.medium,
  'serious': instance.serious,
  'totalemployee': instance.totalEmployee,
};
