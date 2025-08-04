// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'summary_dashboard_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SummaryDashboardModel _$SummaryDashboardModelFromJson(
  Map<String, dynamic> json,
) => SummaryDashboardModel(
  production: BucketModel.fromJson(json['production'] as Map<String, dynamic>),
  settingRatio: BucketModel.fromJson(
    json['settingRatio'] as Map<String, dynamic>,
  ),
  spkAccuracy: BucketModel.fromJson(
    json['spkAccuracy'] as Map<String, dynamic>,
  ),
  costLabor: BucketModel.fromJson(json['costLabor'] as Map<String, dynamic>),
  costMaterial: BucketModel.fromJson(
    json['costMaterial'] as Map<String, dynamic>,
  ),
  costOverhead: BucketModel.fromJson(
    json['costOverhead'] as Map<String, dynamic>,
  ),
  fotp: BucketModel.fromJson(json['fotp'] as Map<String, dynamic>),
  costOvertime: BucketModel.fromJson(
    json['costOvertime'] as Map<String, dynamic>,
  ),
  ftt: BucketModel.fromJson(json['ftt'] as Map<String, dynamic>),
  concp: BucketModel.fromJson(json['concp'] as Map<String, dynamic>),
  sustainability: BucketModel.fromJson(
    json['sustainability'] as Map<String, dynamic>,
  ),
  miScore: BucketModel.fromJson(json['miScore'] as Map<String, dynamic>),
  mediumAccidents: BucketModel.fromJson(
    json['mediumAccidents'] as Map<String, dynamic>,
  ),
  seriousAccidents: BucketModel.fromJson(
    json['seriousAccidents'] as Map<String, dynamic>,
  ),
  fatalityAccidents: BucketModel.fromJson(
    json['fatalityAccidents'] as Map<String, dynamic>,
  ),
  criticalNearMiss: BucketModel.fromJson(
    json['criticalNearMiss'] as Map<String, dynamic>,
  ),
  auditCompliance: BucketModel.fromJson(
    json['auditCompliance'] as Map<String, dynamic>,
  ),
  selfAssesment: BucketModel.fromJson(
    json['selfAssesment'] as Map<String, dynamic>,
  ),
  majorFinding: BucketModel.fromJson(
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
