import 'dart:developer';

import 'package:dartz/dartz.dart';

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

  TresholdColor _determineTresholdColor(String rate, TresholdEntity treshold) {
    final rateDouble = double.tryParse(rate.replaceAll('%', '')) ?? 0;
    log(
      'rateDouble: $rateDouble, max: ${treshold.max}, mid: ${treshold.mid}, min: ${treshold.min}',
    );

    switch (treshold.thresholdType) {
      case 'Under':
        if (rateDouble > treshold.max) {
          return TresholdColor.red;
        } else if (rateDouble > treshold.mid && rateDouble <= treshold.max) {
          return TresholdColor.yellow;
        } else if (rateDouble > treshold.min && rateDouble <= treshold.mid) {
          return TresholdColor.green;
        } else {
          return TresholdColor.grey;
        }

      case 'Over':
        if (rateDouble > treshold.max) {
          return TresholdColor.green;
        } else if (rateDouble > treshold.mid && rateDouble <= treshold.max) {
          return TresholdColor.yellow;
        } else if (rateDouble > treshold.min && rateDouble <= treshold.mid) {
          return TresholdColor.red;
        } else {
          return TresholdColor.grey;
        }

      case 'Exact':
        return rateDouble != treshold.max
            ? TresholdColor.red
            : TresholdColor.green;

      default:
        return TresholdColor.grey;
    }
  }

  // IndexRate _determineIndexRate(TresholdEntity indexRateTreshold) {
  //   if (indexRateTreshold.thresholdType == 'Over') {
  //     return IndexRate.over;
  //   } else {
  //     return IndexRate.under;
  //   }
  // }

  ProductionBucketEntity _calculateProductionBucket(
    TargetEntity production,
    TresholdEntity productionColorTreshold,
    // TresholdEntity productionIndexRateTreshold,
  ) {
    final productionColor = _determineTresholdColor(
      production.rate,
      productionColorTreshold,
    );

    // final productionIndexRate = _determineIndexRate(
    //   productionIndexRateTreshold,
    // );
    // final productionWithIndexRate = production.copyWith(
    //   indexRate: productionIndexRate,
    // );

    return ProductionBucketEntity(productionColor, production);
  }

  SettingRatioBucketEntity _calculateSettingRatioBucket(
    TargetEntity settingRatio,
    TargetEntity spkAccuracy,
    TresholdEntity settingRatioColorTreshold,
    // TresholdEntity settingRatioIndexRateTreshold,
    // TresholdEntity spkAccuracyIndexRateTreshold,
  ) {
    final settingRatioColor = _determineTresholdColor(
      settingRatio.rate,
      settingRatioColorTreshold,
    );

    // final settingRatioIndexRate = _determineIndexRate(
    //   settingRatioIndexRateTreshold,
    // );
    // final spkAccuracyIndexRate = _determineIndexRate(
    //   spkAccuracyIndexRateTreshold,
    // );
    // final settingRatioWithIndexRate = settingRatio.copyWith(
    //   indexRate: settingRatioIndexRate,
    // );
    // final spkAccuracyWithIndexRate = spkAccuracy.copyWith(
    //   indexRate: spkAccuracyIndexRate,
    // );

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
    // TresholdEntity costLaborIndexRateTreshold,
    // TresholdEntity costMaterialIndexRateTreshold,
    // TresholdEntity costOverheadIndexRateTreshold,
  ) {
    final costLaborColor = _determineTresholdColor(
      costLabor.rate,
      costBudgetColorTreshold,
    );
    final costMaterialColor = _determineTresholdColor(
      costMaterial.rate,
      costBudgetColorTreshold,
    );
    final costOverheadColor = _determineTresholdColor(
      costMaterial.rate,
      costBudgetColorTreshold,
    );

    final colors = [costLaborColor, costMaterialColor, costOverheadColor];

    TresholdColor colorBucket;

    if (colors.contains(TresholdColor.red)) {
      colorBucket = TresholdColor.red;
    } else if (colors.contains(TresholdColor.yellow)) {
      colorBucket = TresholdColor.yellow;
    } else if (colors.every((color) => color == TresholdColor.green)) {
      colorBucket = TresholdColor.green;
    } else {
      colorBucket = TresholdColor.grey;
    }

    // final costLaborIndexRate = _determineIndexRate(costLaborIndexRateTreshold);
    // final costMaterialIndexRate = _determineIndexRate(
    //   costMaterialIndexRateTreshold,
    // );
    // final costOverheadIndexRate = _determineIndexRate(
    //   costOverheadIndexRateTreshold,
    // );
    // final costLaborWithIndexRate = costLabor.copyWith(
    //   indexRate: costLaborIndexRate,
    // );
    // final costMaterialWithIndexRate = costMaterial.copyWith(
    //   indexRate: costMaterialIndexRate,
    // );
    // final costOverheadWithIndexRate = costOverhead.copyWith(
    //   indexRate: costOverheadIndexRate,
    // );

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
    // TresholdEntity fttIndexRateTreshold,
  ) {
    final fttColor = _determineTresholdColor(ftt.rate, fttColorTreshold);

    // final fttIndexRate = _determineIndexRate(fttIndexRateTreshold);
    // final fttWithIndexRate = ftt.copyWith(indexRate: fttIndexRate);

    return FttBucketEntity(fttColor, ftt);
  }

  FotpBucketEntity _calculateFotpBucket(
    TargetEntity fotp,
    TargetEntity costOvertime,
    TresholdEntity fotpColorTreshold,
    // TresholdEntity fotpIndexRateTreshold,
    // TresholdEntity costOvertimeIndexRateTreshold,
  ) {
    final fotpColor = _determineTresholdColor(fotp.rate, fotpColorTreshold);

    // final fotpIndexRate = _determineIndexRate(fotpIndexRateTreshold);
    // final costOvertimeIndexRate = _determineIndexRate(
    //   costOvertimeIndexRateTreshold,
    // );
    // final fotpWithIndexRate = fotp.copyWith(indexRate: fotpIndexRate);
    // final costOvertimeWithIndexRate = costOvertime.copyWith(
    //   indexRate: costOvertimeIndexRate,
    // );

    return FotpBucketEntity(fotpColor, fotp, costOvertime);
  }

  ConcpBucketEntity _calculateConcpBucket(
    TargetEntity concp,
    TresholdEntity cocnpColorTreshold,
    // TresholdEntity cocnpIndexRateTreshold,
  ) {
    final concpColor = _determineTresholdColor(concp.rate, cocnpColorTreshold);

    // final concpIndexRate = _determineIndexRate(cocnpIndexRateTreshold);
    // final concpWithIndexRate = concp.copyWith(indexRate: concpIndexRate);

    return ConcpBucketEntity(concpColor, concp);
  }

  SustainabilityBucketEntity _calculateSustainabilityBucket(
    TargetEntity sustainability,
    TresholdEntity sustainabilityColorTreshold,
    // TresholdEntity sustainabilityIndexRateTreshold,
  ) {
    final sustainabilityColor = _determineTresholdColor(
      sustainability.rate,
      sustainabilityColorTreshold,
    );

    // final sustainabilityIndexRate = _determineIndexRate(
    //   sustainabilityIndexRateTreshold,
    // );
    // final sustainabilityWithIndexRate = sustainability.copyWith(
    //   indexRate: sustainabilityIndexRate,
    // );

    return SustainabilityBucketEntity(sustainabilityColor, sustainability);
  }

  MiScoreBucketEntity _calculateMiScoreBucket(
    TargetEntity miScore,
    TresholdEntity miScoreColorTreshold,
  ) {
    final miScoreColor = _determineTresholdColor(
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
    // TresholdEntity accidentsMediumIndexRateTreshold,
    // TresholdEntity accidentsSeriousIndexRateTreshold,
    // TresholdEntity accidentsFatalityIndexRateTreshold,
  ) {
    final mediumAccidentsColor = _determineTresholdColor(
      mediumAccidents.rate,
      accidentsColorTreshold,
    );
    final seriousAccidentsColor = _determineTresholdColor(
      seriousAccidents.rate,
      accidentsColorTreshold,
    );
    final fatalityAccidentsColor = _determineTresholdColor(
      fatalityAccidents.rate,
      accidentsColorTreshold,
    );

    final colors = [
      mediumAccidentsColor,
      seriousAccidentsColor,
      fatalityAccidentsColor,
    ];

    TresholdColor colorBucket;

    if (colors.contains(TresholdColor.red)) {
      colorBucket = TresholdColor.red;
    } else if (colors.contains(TresholdColor.yellow)) {
      colorBucket = TresholdColor.yellow;
    } else if (colors.every((color) => color == TresholdColor.green)) {
      colorBucket = TresholdColor.green;
    } else {
      colorBucket = TresholdColor.grey;
    }

    // final mediumAccidentsIndexRate = _determineIndexRate(
    //   accidentsMediumIndexRateTreshold,
    // );
    // final seriousAccidentsIndexRate = _determineIndexRate(
    //   accidentsSeriousIndexRateTreshold,
    // );
    // final fatalityccidentsIndexRate = _determineIndexRate(
    //   accidentsFatalityIndexRateTreshold,
    // );
    // final mediumAccidentsWithIndexRate = mediumAccidents.copyWith(
    //   indexRate: mediumAccidentsIndexRate,
    // );
    // final seriousAccidentsWithIndexRate = seriousAccidents.copyWith(
    //   indexRate: seriousAccidentsIndexRate,
    // );
    // final fatalityAccidentsWithIndexRate = fatalityAccidents.copyWith(
    //   indexRate: fatalityccidentsIndexRate,
    // );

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
    final nearmissColor = _determineTresholdColor(
      nearmiss.result,
      nearmissColorTreshold,
    );

    // final nearmissIndexRate = _determineIndexRate(nearmissIndexRateTreshold);
    // final nearmissWithIndex = nearmiss.copyWith(indexRate: nearmissIndexRate);

    return NearMissBucketEntity(nearmissColor, nearmiss);
  }

  AuditComplianceBucketEntity _calculateAuditComplianceBucket(
    TargetEntity auditComply,
    TargetEntity selfAssesment,
    TargetEntity majorFinding,
    TresholdEntity auditComplianceColorTreshold,
    // TresholdEntity auditComplyIndexRateTreshold,
    // TresholdEntity selfAssesmentIndexRateTreshold,
    // TresholdEntity majorFindingIndexRateTreshold,
  ) {
    final auditComplianceColor = _determineTresholdColor(
      auditComply.rate,
      auditComplianceColorTreshold,
    );

    // final auditComplyIndexRate = _determineIndexRate(
    //   auditComplyIndexRateTreshold,
    // );
    // final selfAssesmentIndexRate = _determineIndexRate(
    //   selfAssesmentIndexRateTreshold,
    // );
    // final majorFindingIndexRate = _determineIndexRate(
    //   majorFindingIndexRateTreshold,
    // );
    // final auditComplyWithIndexRate = auditComply.copyWith(
    //   indexRate: auditComplyIndexRate,
    // );
    // final selfAssesmentWithIndexRate = selfAssesment.copyWith(
    //   indexRate: selfAssesmentIndexRate,
    // );
    // final majorFindingWithIndexRate = majorFinding.copyWith(
    //   indexRate: majorFindingIndexRate,
    // );

    return AuditComplianceBucketEntity(
      auditComplianceColor,
      // auditComplyWithIndexRate,
      // selfAssesmentWithIndexRate,
      auditComply,
      selfAssesment,
      majorFinding,
    );
  }
}
