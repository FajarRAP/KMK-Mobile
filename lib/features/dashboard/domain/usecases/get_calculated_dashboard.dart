import 'dart:developer';

import 'package:dartz/dartz.dart';

import '../../../../core/enums/enums.dart';
import '../../../../core/error/failure.dart';
import '../entities/calculated_dashboard_entity.dart';
import '../entities/target_entity.dart';
import '../entities/treshold_entity.dart';
import '../repositories/dashboard_repository.dart';

class GetCalculatedDashboard {
  final DashboardRepository dashboardRepository;

  GetCalculatedDashboard({required this.dashboardRepository});

  Future<Either<Failure, CalculatedDashboardEntity>> call(
    String accessToken,
    String startDate,
    String endDate,
    String orgId,
    String periodCategory,
  ) async {
    final summaryDashboardResult = await dashboardRepository
        .getSummaryDashboard(accessToken, startDate, endDate, periodCategory);

    final tresholdResult = await dashboardRepository.getTresholdSettings(
      accessToken,
      orgId,
      startDate,
      endDate,
    );

    // return tresholdResult.fold((failure) => Left(failure), (tresholdsEntity) {
    // final indexRateTreshold = tresholdsEntity
    //     .where(
    //       (tresholdEntity) => tresholdEntity.thresholdName
    //           .toLowerCase()
    //           .contains('Index Rate'.toLowerCase()),
    //     )
    //     .toList();
    // log('indexRateTreshold: ${indexRateTreshold.length}');

    // // Get index rate for each bucket
    // final productionIndexRateTreshold = indexRateTreshold.firstWhere(
    //   (e) => e.thresholdName == 'Index Rate - Production',
    // );
    // log(
    //   'productionIndexRateTreshold: ${productionIndexRateTreshold.thresholdName}',
    // );
    // final settingRatioIndexRateTreshold = indexRateTreshold.firstWhere(
    //   (e) => e.thresholdName == 'Index Rate - Setting Ratio',
    // );
    // final spkAccuracyIndexRateTreshold = indexRateTreshold.firstWhere(
    //   (e) => e.thresholdName == 'Index Rate - SPK Accuracy',
    // );
    // final costLaborIndexRateTreshold = indexRateTreshold.firstWhere(
    //   (e) => e.thresholdName == 'Index Rate - Labor Cost',
    // );
    // final costMaterialIndexRateTreshold = indexRateTreshold.firstWhere(
    //   (e) => e.thresholdName == 'Index Rate - Material Cost',
    // );
    // final costOverheadIndexRateTreshold = indexRateTreshold.firstWhere(
    //   (e) => e.thresholdName == 'Index Rate - Overhead',
    // );
    // final fttIndexRateTreshold = indexRateTreshold.firstWhere(
    //   (e) => e.thresholdName == 'Index Rate - FTT',
    // );
    // final fotpIndexRateTreshold = indexRateTreshold.firstWhere(
    //   (e) => e.thresholdName == 'Index Rate - FOTP',
    // );
    // final overtimeCostIndexRateTreshold = indexRateTreshold.firstWhere(
    //   (e) => e.thresholdName == 'Index Rate - Overtime Cost',
    // );
    // final concpIndexRateTreshold = indexRateTreshold.firstWhere(
    //   (e) => e.thresholdName == 'Index Rate - CoNCP',
    // );
    // final sustainabilityIndexRateTreshold = indexRateTreshold.firstWhere(
    //   (e) => e.thresholdName == 'Index Rate - Sustainability',
    // );
    // final accidentsMediumIndexRateTreshold = indexRateTreshold.firstWhere(
    //   (e) => e.thresholdName == 'Index Rate - Accidents Medium',
    // );
    // final accidentsSeriousIndexRateTreshold = indexRateTreshold.firstWhere(
    //   (e) => e.thresholdName == 'Index Rate - Accidents Serious',
    // );
    // final accidentsFatalityIndexRateTreshold = indexRateTreshold.firstWhere(
    //   (e) => e.thresholdName == 'Index Rate - Accidents Fatality',
    // );
    // final nearmissIndexRateTreshold = indexRateTreshold.firstWhere(
    //   (e) => e.thresholdName == 'Index Rate - Nearmiss',
    // );
    // final auditMajorIndexRateTreshold = indexRateTreshold.firstWhere(
    //   (e) => e.thresholdName == 'Index Rate - Audit Major',
    // );
    // final selfAssesmentIndexRateTreshold = indexRateTreshold.firstWhere(
    //   (e) => e.thresholdName == 'Index Rate - Self Assesment',
    // );
    // final auditComplyIndexRateTreshold = indexRateTreshold.firstWhere(
    //   (e) => e.thresholdName == 'Index Rate - Audit Comply',
    // );

    // });

    return summaryDashboardResult.fold((failure) => Left(failure), (
      summaryDashboardEntitiy,
    ) {
      return tresholdResult.fold((failure) => Left(failure), (tresholdsEntity) {
        // Get color treshold
        final colorTreshold = tresholdsEntity
            .where(
              (tresholdEntity) => !tresholdEntity.thresholdName
                  .toLowerCase()
                  .contains('Index Rate'.toLowerCase()),
            )
            .toList();
        // Get color treshold for each bucket
        final productionColorTreshold = colorTreshold.firstWhere(
          (e) => e.category == 'Production',
        );
        final settingRatioColorTreshold = colorTreshold.firstWhere(
          (e) => e.category == 'Setting Ratio',
        );
        final costBudgetColorTreshold = colorTreshold.firstWhere(
          (e) => e.category == 'Cost and Budget',
        );
        final fttColorTreshold = colorTreshold.firstWhere(
          (e) => e.category == 'FTT',
        );
        final fotpColorTreshold = colorTreshold.firstWhere(
          (e) => e.category == 'FOTP' && e.thresholdName == 'FOTP',
        );
        final concpColorTreshold = colorTreshold.firstWhere(
          (e) => e.category == 'CoNCP',
        );
        final sustainabilityColorTreshold = colorTreshold.firstWhere(
          (e) => e.category == 'Sustainability',
        );
        final miScoreColorTreshold = colorTreshold.firstWhere(
          (e) => e.category == 'MI Score',
        );
        final accidentsColorTreshold = colorTreshold.firstWhere(
          (e) => e.category == 'HSE' && e.thresholdName == 'Accidents',
        );
        final nearmissColorTreshold = colorTreshold.firstWhere(
          (e) => e.category == 'HSE' && e.thresholdName == 'Nearmiss',
        );
        final auditComplianceColorTreshold = colorTreshold.firstWhere(
          (e) => e.category == 'Compliance' && e.thresholdName == 'Audit',
        );

        // Calculate production bucket
        final productionBucket = _calculateProductionBucket(
          summaryDashboardEntitiy.production,
          productionColorTreshold,
          // productionIndexRateTreshold,
        );
        // Calculate setting ratio bucket
        final settingRatioBucket = _calculateSettingRatioBucket(
          summaryDashboardEntitiy.settingRatio,
          summaryDashboardEntitiy.spkAccuracy,
          // settingRatioIndexRateTreshold,
          // spkAccuracyIndexRateTreshold,
          settingRatioColorTreshold,
        );
        // Calculate setting ratio bucket
        final costBudgetBucket = _calculateCostBudgetBucket(
          summaryDashboardEntitiy.costLabor,
          summaryDashboardEntitiy.costMaterial,
          summaryDashboardEntitiy.costOverhead,
          // costOverheadIndexRateTreshold,
          // costLaborIndexRateTreshold,
          // costMaterialIndexRateTreshold,
          costBudgetColorTreshold,
        );
        // Calculate ftt bucket
        final fttBucket = _calculateFttBucket(
          summaryDashboardEntitiy.ftt,
          fttColorTreshold,
          // fttIndexRateTreshold,
        );
        // Calculate fotp bucket
        final fotpBucket = _calculateFotpBucket(
          summaryDashboardEntitiy.fotp,
          summaryDashboardEntitiy.costOvertime,
          fotpColorTreshold,
          // fotpIndexRateTreshold,
          // overtimeCostIndexRateTreshold,
        );
        // Calculate concp bucket
        final concpBucket = _calculateConcpBucket(
          summaryDashboardEntitiy.concp,
          concpColorTreshold,
          // concpIndexRateTreshold,
        );
        // Calculate sustainability bucket
        final sustainabilityBucket = _calculateSustainabilityBucket(
          summaryDashboardEntitiy.sustainability,
          sustainabilityColorTreshold,
          // sustainabilityIndexRateTreshold,
        );
        // Calculate mi score bucket
        final miScoreBucket = _calculateMiScoreBucket(
          summaryDashboardEntitiy.miScore,
          miScoreColorTreshold,
        );
        // Calculate mi score bucket
        final accidentsBucket = _calculateAccidentsBucket(
          summaryDashboardEntitiy.mediumAccidents,
          summaryDashboardEntitiy.seriousAccidents,
          summaryDashboardEntitiy.fatalityAccidents,
          accidentsColorTreshold,
          // accidentsMediumIndexRateTreshold,
          // accidentsSeriousIndexRateTreshold,
          // accidentsFatalityIndexRateTreshold,
        );
        // Calculate near miss bucket
        final nearMissBucket = _calculateNearMissBucket(
          summaryDashboardEntitiy.criticalNearMiss,
          nearmissColorTreshold,
          // nearmissIndexRateTreshold,
        );
        // Calculate audit compliance bucket
        final auditComplianceBucket = _calculateAuditComplianceBucket(
          summaryDashboardEntitiy.auditCompliance,
          summaryDashboardEntitiy.selfAssesment,
          summaryDashboardEntitiy.majorFinding,
          auditComplianceColorTreshold,
          // auditComplyIndexRateTreshold,
          // selfAssesmentIndexRateTreshold,
          // auditMajorIndexRateTreshold,
        );

        // Return calculated dashboard entity
        return Right(
          CalculatedDashboardEntity(
            productionBucket,
            settingRatioBucket,
            costBudgetBucket,
            fttBucket,
            fotpBucket,
            concpBucket,
            sustainabilityBucket,
            miScoreBucket,
            accidentsBucket,
            nearMissBucket,
            auditComplianceBucket,
          ),
        );
      });
    });
  }

  ThresholdColor _determineThresholdColor(
    String rate,
    TresholdEntity treshold,
  ) {
    final rateDouble = double.tryParse(rate.replaceAll('%', '')) ?? 0;
    log(
      'rateDouble: $rateDouble, max: ${treshold.max}, mid: ${treshold.mid}, min: ${treshold.min}',
    );

    switch (treshold.thresholdType) {
      case 'Under':
        if (rateDouble > treshold.max) {
          return ThresholdColor.red;
        } else if (rateDouble > treshold.mid && rateDouble <= treshold.max) {
          return ThresholdColor.yellow;
        } else if (rateDouble > treshold.min && rateDouble <= treshold.mid) {
          return ThresholdColor.green;
        } else {
          return ThresholdColor.grey;
        }

      case 'Over':
        if (rateDouble > treshold.max) {
          return ThresholdColor.green;
        } else if (rateDouble > treshold.mid && rateDouble <= treshold.max) {
          return ThresholdColor.yellow;
        } else if (rateDouble > treshold.min && rateDouble <= treshold.mid) {
          return ThresholdColor.red;
        } else {
          return ThresholdColor.grey;
        }

      case 'Exact':
        return rateDouble != treshold.max
            ? ThresholdColor.red
            : ThresholdColor.green;

      default:
        return ThresholdColor.grey;
    }
  }

  ProductionBucketEntity _calculateProductionBucket(
    TargetEntity production,
    TresholdEntity productionColorTreshold,
  ) {
    final productionColor = _determineThresholdColor(
      production.rate,
      productionColorTreshold,
    );

    return ProductionBucketEntity(productionColor, production);
  }

  SettingRatioBucketEntity _calculateSettingRatioBucket(
    TargetEntity settingRatio,
    TargetEntity spkAccuracy,
    TresholdEntity settingRatioColorTreshold,
  ) {
    final settingRatioColor = _determineThresholdColor(
      settingRatio.rate,
      settingRatioColorTreshold,
    );

    return SettingRatioBucketEntity(
      settingRatioColor,
      settingRatio,
      spkAccuracy,
    );
  }

  CostBudgetBucketEntity _calculateCostBudgetBucket(
    TargetEntity costLabor,
    TargetEntity costMaterial,
    TargetEntity costOverhead,
    TresholdEntity costBudgetColorTreshold,
  ) {
    final costLaborColor = _determineThresholdColor(
      costLabor.rate,
      costBudgetColorTreshold,
    );
    final costMaterialColor = _determineThresholdColor(
      costMaterial.rate,
      costBudgetColorTreshold,
    );
    final costOverheadColor = _determineThresholdColor(
      costMaterial.rate,
      costBudgetColorTreshold,
    );

    final colors = [costLaborColor, costMaterialColor, costOverheadColor];

    ThresholdColor colorBucket;

    if (colors.contains(ThresholdColor.red)) {
      colorBucket = ThresholdColor.red;
    } else if (colors.contains(ThresholdColor.yellow)) {
      colorBucket = ThresholdColor.yellow;
    } else if (colors.every((color) => color == ThresholdColor.green)) {
      colorBucket = ThresholdColor.green;
    } else {
      colorBucket = ThresholdColor.grey;
    }

    return CostBudgetBucketEntity(
      colorBucket,
      costLabor,
      costMaterial,
      costOverhead,
    );
  }

  FttBucketEntity _calculateFttBucket(
    TargetEntity ftt,
    TresholdEntity fttColorTreshold,
  ) {
    final fttColor = _determineThresholdColor(ftt.rate, fttColorTreshold);

    return FttBucketEntity(fttColor, ftt);
  }

  FotpBucketEntity _calculateFotpBucket(
    TargetEntity fotp,
    TargetEntity costOvertime,
    TresholdEntity fotpColorTreshold,
  ) {
    final fotpColor = _determineThresholdColor(fotp.rate, fotpColorTreshold);

    return FotpBucketEntity(fotpColor, fotp, costOvertime);
  }

  ConcpBucketEntity _calculateConcpBucket(
    TargetEntity concp,
    TresholdEntity cocnpColorTreshold,
  ) {
    final concpColor = _determineThresholdColor(concp.rate, cocnpColorTreshold);

    return ConcpBucketEntity(concpColor, concp);
  }

  SustainabilityBucketEntity _calculateSustainabilityBucket(
    TargetEntity sustainability,
    TresholdEntity sustainabilityColorTreshold,
  ) {
    final sustainabilityColor = _determineThresholdColor(
      sustainability.rate,
      sustainabilityColorTreshold,
    );

    return SustainabilityBucketEntity(sustainabilityColor, sustainability);
  }

  MiScoreBucketEntity _calculateMiScoreBucket(
    TargetEntity miScore,
    TresholdEntity miScoreColorTreshold,
  ) {
    final miScoreColor = _determineThresholdColor(
      miScore.result,
      miScoreColorTreshold,
    );
    return MiScoreBucketEntity(miScoreColor, miScore);
  }

  AccidentsBucketEntity _calculateAccidentsBucket(
    TargetEntity mediumAccidents,
    TargetEntity seriousAccidents,
    TargetEntity fatalityAccidents,
    TresholdEntity accidentsColorTreshold,
  ) {
    final mediumAccidentsColor = _determineThresholdColor(
      mediumAccidents.rate,
      accidentsColorTreshold,
    );
    final seriousAccidentsColor = _determineThresholdColor(
      seriousAccidents.rate,
      accidentsColorTreshold,
    );
    final fatalityAccidentsColor = _determineThresholdColor(
      fatalityAccidents.rate,
      accidentsColorTreshold,
    );

    final colors = [
      mediumAccidentsColor,
      seriousAccidentsColor,
      fatalityAccidentsColor,
    ];

    ThresholdColor colorBucket;

    if (colors.contains(ThresholdColor.red)) {
      colorBucket = ThresholdColor.red;
    } else if (colors.contains(ThresholdColor.yellow)) {
      colorBucket = ThresholdColor.yellow;
    } else if (colors.every((color) => color == ThresholdColor.green)) {
      colorBucket = ThresholdColor.green;
    } else {
      colorBucket = ThresholdColor.grey;
    }

    return AccidentsBucketEntity(
      colorBucket,
      mediumAccidents,
      seriousAccidents,
      fatalityAccidents,
    );
  }

  NearMissBucketEntity _calculateNearMissBucket(
    TargetEntity nearmiss,
    TresholdEntity nearmissColorTreshold,
    // TresholdEntity nearmissIndexRateTreshold,
  ) {
    final nearmissColor = _determineThresholdColor(
      nearmiss.result,
      nearmissColorTreshold,
    );

    return NearMissBucketEntity(nearmissColor, nearmiss);
  }

  AuditComplianceBucketEntity _calculateAuditComplianceBucket(
    TargetEntity auditComply,
    TargetEntity selfAssesment,
    TargetEntity majorFinding,
    TresholdEntity auditComplianceColorTreshold,
  ) {
    final auditComplianceColor = _determineThresholdColor(
      auditComply.rate,
      auditComplianceColorTreshold,
    );

    return AuditComplianceBucketEntity(
      auditComplianceColor,
      auditComply,
      selfAssesment,
      majorFinding,
    );
  }
}
