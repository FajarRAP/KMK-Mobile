import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/summary_dashboard_entity.dart';
import 'target_model.dart';

part 'summary_dashboard_model.g.dart';

@JsonSerializable()
class SummaryDashboardModel {
  final TargetModel production;
  final TargetModel settingRatio;
  final TargetModel spkAccuracy;
  final TargetModel costLabor;
  final TargetModel costMaterial;
  final TargetModel costOverhead;
  final TargetModel fotp;
  final TargetModel costOvertime;
  final TargetModel ftt;
  final TargetModel concp;
  final TargetModel sustainability;
  final TargetModel miScore;
  final TargetModel mediumAccidents;
  final TargetModel seriousAccidents;
  final TargetModel fatalityAccidents;
  final TargetModel criticalNearMiss;
  final TargetModel auditCompliance;
  final TargetModel selfAssesment;
  final TargetModel majorFinding;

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
