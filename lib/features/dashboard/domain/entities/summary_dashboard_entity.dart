import 'bucket_entity.dart';

class SummaryDashboardEntity {
  final BucketEntity production;
  final BucketEntity settingRatio;
  final BucketEntity spkAccuracy;
  final BucketEntity costLabor;
  final BucketEntity costMaterial;
  final BucketEntity costOverhead;
  final BucketEntity fotp;
  final BucketEntity costOvertime;
  final BucketEntity ftt;
  final BucketEntity concp;
  final BucketEntity sustainability;
  final BucketEntity miScore;
  final BucketEntity mediumAccidents;
  final BucketEntity seriousAccidents;
  final BucketEntity fatalityAccidents;
  final BucketEntity criticalNearMiss;
  final BucketEntity auditCompliance;
  final BucketEntity selfAssesment;
  final BucketEntity majorFinding;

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
