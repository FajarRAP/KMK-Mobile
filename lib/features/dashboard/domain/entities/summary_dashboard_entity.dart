import 'target_entity.dart';

class SummaryDashboardEntity {
  final TargetEntity production;
  final TargetEntity settingRatio;
  final TargetEntity spkAccuracy;
  final TargetEntity costLabor;
  final TargetEntity costMaterial;
  final TargetEntity costOverhead;
  final TargetEntity fotp;
  final TargetEntity costOvertime;
  final TargetEntity ftt;
  final TargetEntity concp;
  final TargetEntity sustainability;
  final TargetEntity miScore;
  final TargetEntity mediumAccidents;
  final TargetEntity seriousAccidents;
  final TargetEntity fatalityAccidents;
  final TargetEntity criticalNearMiss;
  final TargetEntity auditCompliance;
  final TargetEntity selfAssesment;
  final TargetEntity majorFinding;

  SummaryDashboardEntity({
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
}
