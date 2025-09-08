// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'access_credentials_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccessCredentialsModel _$AccessCredentialsModelFromJson(
  Map<String, dynamic> json,
) => AccessCredentialsModel(
  production: json['production'] as bool,
  settingRatio: json['settingRatio'] as bool,
  fotp: json['fotp'] as bool,
  ftt: json['ftt'] as bool,
  concp: json['concp'] as bool,
  sustainability: json['sustainability'] as bool,
  miScore: json['miScore'] as bool,
  accidents: json['accidents'] as bool,
  nearmiss: json['nearmiss'] as bool,
  compliance: json['compliance'] as bool,
  costBudget: json['costBudget'] as bool,
);

Map<String, dynamic> _$AccessCredentialsModelToJson(
  AccessCredentialsModel instance,
) => <String, dynamic>{
  'production': instance.production,
  'settingRatio': instance.settingRatio,
  'fotp': instance.fotp,
  'ftt': instance.ftt,
  'concp': instance.concp,
  'sustainability': instance.sustainability,
  'miScore': instance.miScore,
  'accidents': instance.accidents,
  'nearmiss': instance.nearmiss,
  'compliance': instance.compliance,
  'costBudget': instance.costBudget,
};
