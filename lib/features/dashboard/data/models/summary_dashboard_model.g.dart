// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'summary_dashboard_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SummaryDashboardModel _$SummaryDashboardModelFromJson(
  Map<String, dynamic> json,
) => SummaryDashboardModel(
  production: TargetModel.fromJson(json['production'] as Map<String, dynamic>),
  settingRatio: TargetModel.fromJson(
    json['settingRatio'] as Map<String, dynamic>,
  ),
  spkAccuracy: TargetModel.fromJson(
    json['spkAccuracy'] as Map<String, dynamic>,
  ),
  costLabor: TargetModel.fromJson(json['costLabor'] as Map<String, dynamic>),
  costMaterial: TargetModel.fromJson(
    json['costMaterial'] as Map<String, dynamic>,
  ),
  costOverhead: TargetModel.fromJson(
    json['costOverhead'] as Map<String, dynamic>,
  ),
  fotp: TargetModel.fromJson(json['fotp'] as Map<String, dynamic>),
  costOvertime: TargetModel.fromJson(
    json['costOvertime'] as Map<String, dynamic>,
  ),
  ftt: TargetModel.fromJson(json['ftt'] as Map<String, dynamic>),
  concp: TargetModel.fromJson(json['concp'] as Map<String, dynamic>),
  sustainability: TargetModel.fromJson(
    json['sustainability'] as Map<String, dynamic>,
  ),
  miScore: TargetModel.fromJson(json['miScore'] as Map<String, dynamic>),
  mediumAccidents: TargetModel.fromJson(
    json['mediumAccidents'] as Map<String, dynamic>,
  ),
  seriousAccidents: TargetModel.fromJson(
    json['seriousAccidents'] as Map<String, dynamic>,
  ),
  fatalityAccidents: TargetModel.fromJson(
    json['fatalityAccidents'] as Map<String, dynamic>,
  ),
  criticalNearMiss: TargetModel.fromJson(
    json['criticalNearMiss'] as Map<String, dynamic>,
  ),
  auditCompliance: TargetModel.fromJson(
    json['auditCompliance'] as Map<String, dynamic>,
  ),
  selfAssesment: TargetModel.fromJson(
    json['selfAssesment'] as Map<String, dynamic>,
  ),
  majorFinding: TargetModel.fromJson(
    json['majorFinding'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$SummaryDashboardModelToJson(
  SummaryDashboardModel instance,
) => <String, dynamic>{
  'production': instance.production,
  'settingRatio': instance.settingRatio,
  'spkAccuracy': instance.spkAccuracy,
  'costLabor': instance.costLabor,
  'costMaterial': instance.costMaterial,
  'costOverhead': instance.costOverhead,
  'fotp': instance.fotp,
  'costOvertime': instance.costOvertime,
  'ftt': instance.ftt,
  'concp': instance.concp,
  'sustainability': instance.sustainability,
  'miScore': instance.miScore,
  'mediumAccidents': instance.mediumAccidents,
  'seriousAccidents': instance.seriousAccidents,
  'fatalityAccidents': instance.fatalityAccidents,
  'criticalNearMiss': instance.criticalNearMiss,
  'auditCompliance': instance.auditCompliance,
  'selfAssesment': instance.selfAssesment,
  'majorFinding': instance.majorFinding,
};
