// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sustainability_by_organization_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SustainabilityByOrganizationModel _$SustainabilityByOrganizationModelFromJson(
  Map<String, dynamic> json,
) => SustainabilityByOrganizationModel(
  sustainabilityIndex: json['sustainabilityIndex'] as String,
  buckets: (json['buckets'] as List<dynamic>)
      .map((e) => BucketModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SustainabilityByOrganizationModelToJson(
  SustainabilityByOrganizationModel instance,
) => <String, dynamic>{
  'sustainabilityIndex': instance.sustainabilityIndex,
  'buckets': instance.buckets.map((e) => e.toJson()).toList(),
};
