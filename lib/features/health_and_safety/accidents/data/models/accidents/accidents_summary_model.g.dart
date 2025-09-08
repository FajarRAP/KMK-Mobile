// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'accidents_summary_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccidentsSummaryModel _$AccidentsSummaryModelFromJson(
  Map<String, dynamic> json,
) => AccidentsSummaryModel(
  medium: (json['medium'] as num?)?.toInt(),
  serious: (json['serious'] as num?)?.toInt(),
  fatality: (json['fatality'] as num?)?.toInt(),
  details: (json['details'] as List<dynamic>?)
      ?.map((e) => AccidentsSummaryModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  location: json['location'] as String?,
);

Map<String, dynamic> _$AccidentsSummaryModelToJson(
  AccidentsSummaryModel instance,
) => <String, dynamic>{
  'medium': instance.medium,
  'serious': instance.serious,
  'fatality': instance.fatality,
  'details': instance.details,
  'location': instance.location,
};
