import 'package:kmk/features/dashboard/domain/entities/treshold_entity.dart';

import 'target_entity.dart';

class CalculatedDashboardEntity {
  final ProductionBucketEntity productionBucket;
  final SettingRatioBucketEntity settingRatioBucket;
  final CostBudgetBucketEntity costBudgetBucket;
  final FttBucketEntity fttBucket;
  final FotpBucketEntity fotpBucket;
  final ConcpBucketEntity concpBucket;
  final SustainabilityBucketEntity sustainabilityBucket;
  final MiScoreBucketEntity miScoreBucket;
  final AccidentsBucketEntity accidentsBucket;
  final NearMissBucketEntity nearMissBucket;
  final AuditComplianceBucketEntity auditComplianceBucket;

  CalculatedDashboardEntity(
    this.productionBucket,
    this.settingRatioBucket,
    this.costBudgetBucket,
    this.fttBucket,
    this.fotpBucket,
    this.concpBucket,
    this.sustainabilityBucket,
    this.miScoreBucket,
    this.accidentsBucket,
    this.nearMissBucket,
    this.auditComplianceBucket,
  );
}

class ProductionBucketEntity {
  final TresholdColor color;
  final TargetEntity production;

  ProductionBucketEntity(this.color, this.production);
}

class SettingRatioBucketEntity {
  final TresholdColor color;
  final TargetEntity settingRatio;
  final TargetEntity spkAccuracy;

  SettingRatioBucketEntity(this.color, this.settingRatio, this.spkAccuracy);
}

class CostBudgetBucketEntity {
  final TresholdColor color;
  final TargetEntity costLabor;
  final TargetEntity costMaterial;
  final TargetEntity costOverhead;

  CostBudgetBucketEntity(
    this.color,
    this.costLabor,
    this.costMaterial,
    this.costOverhead,
  );
}

class FttBucketEntity {
  final TresholdColor color;
  final TargetEntity ftt;

  FttBucketEntity(this.color, this.ftt);
}

class FotpBucketEntity {
  final TresholdColor color;
  final TargetEntity fotp;
  final TargetEntity costOvertime;

  FotpBucketEntity(this.color, this.fotp, this.costOvertime);
}

class ConcpBucketEntity {
  final TresholdColor color;
  final TargetEntity concp;

  ConcpBucketEntity(this.color, this.concp);
}

class SustainabilityBucketEntity {
  final TresholdColor color;
  final TargetEntity sustainability;

  SustainabilityBucketEntity(this.color, this.sustainability);
}

class MiScoreBucketEntity {
  final TresholdColor color;
  final TargetEntity miScore;

  MiScoreBucketEntity(this.color, this.miScore);
}

class AccidentsBucketEntity {
  final TresholdColor color;
  final TargetEntity mediumAccidents;
  final TargetEntity seriousAccidents;
  final TargetEntity fatalityAccidents;

  AccidentsBucketEntity(
    this.color,
    this.mediumAccidents,
    this.seriousAccidents,
    this.fatalityAccidents,
  );
}

class NearMissBucketEntity {
  final TresholdColor color;
  final TargetEntity criticalNearMiss;

  NearMissBucketEntity(this.color, this.criticalNearMiss);
}

class AuditComplianceBucketEntity {
  final TresholdColor color;
  final TargetEntity auditComply;
  final TargetEntity selfAssesment;
  final TargetEntity majorFindings;

  AuditComplianceBucketEntity(
    this.color,
    this.auditComply,
    this.selfAssesment,
    this.majorFindings,
  );
}
