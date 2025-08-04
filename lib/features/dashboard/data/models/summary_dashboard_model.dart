import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/summary_dashboard_entity.dart';
import 'bucket_model.dart';

part 'summary_dashboard_model.g.dart';

@JsonSerializable()
class SummaryDashboardModel {
  final BucketModel production;
  final BucketModel settingRatio;
  final BucketModel spkAccuracy;
  final BucketModel costLabor;
  final BucketModel costMaterial;
  final BucketModel costOverhead;
  final BucketModel fotp;
  final BucketModel costOvertime;
  final BucketModel ftt;
  final BucketModel concp;
  final BucketModel sustainability;
  final BucketModel miScore;
  final BucketModel mediumAccidents;
  final BucketModel seriousAccidents;
  final BucketModel fatalityAccidents;
  final BucketModel criticalNearMiss;
  final BucketModel auditCompliance;
  final BucketModel selfAssesment;
  final BucketModel majorFinding;

  SummaryDashboardModel({
    required this.production,
    required this.settingRatio,
    required this.spkAccuracy,
    required this.costLabor,
    required this.costMaterial,
    required this.costOverhead,
    required this.fotp,
    required this.costOvertime,
    required this.ftt,
    required this.concp,
    required this.sustainability,
    required this.miScore,
    required this.mediumAccidents,
    required this.seriousAccidents,
    required this.fatalityAccidents,
    required this.criticalNearMiss,
    required this.auditCompliance,
    required this.selfAssesment,
    required this.majorFinding,
  });

  factory SummaryDashboardModel.fromJson(Map<String, dynamic> json) =>
      _$SummaryDashboardModelFromJson(json);

  Map<String, dynamic> toJson() => _$SummaryDashboardModelToJson(this);

  SummaryDashboardEntity toEntity() => SummaryDashboardEntity(
    production: production.toEntity(),
    settingRatio: settingRatio.toEntity(),
    spkAccuracy: spkAccuracy.toEntity(),
    costLabor: costLabor.toEntity(),
    costMaterial: costMaterial.toEntity(),
    costOverhead: costOverhead.toEntity(),
    fotp: fotp.toEntity(),
    costOvertime: costOvertime.toEntity(),
    ftt: ftt.toEntity(),
    concp: concp.toEntity(),
    sustainability: sustainability.toEntity(),
    miScore: miScore.toEntity(),
    mediumAccidents: mediumAccidents.toEntity(),
    seriousAccidents: seriousAccidents.toEntity(),
    fatalityAccidents: fatalityAccidents.toEntity(),
    criticalNearMiss: criticalNearMiss.toEntity(),
    auditCompliance: auditCompliance.toEntity(),
    selfAssesment: selfAssesment.toEntity(),
    majorFinding: majorFinding.toEntity(),
  );
}
