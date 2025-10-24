import 'package:flutter/material.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';

import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/target_entity.dart';

class PercentageRateWidget extends StatelessWidget {
  final TargetName targetName;
  final String percentage;
  final IndexRate indexRate;

  const PercentageRateWidget({
    super.key,
    this.targetName = TargetName.undefined,
    required this.percentage,
    this.indexRate = IndexRate.over,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(right: 6),
      decoration: BoxDecoration(
        color: switch (targetName) {
          TargetName.labor ||
          TargetName.material ||
          TargetName.overhead ||
          TargetName.concp ||
          TargetName.costOvertime ||
          TargetName.accidentsMedium ||
          TargetName.accidentsSerious ||
          TargetName.accidentsFatality ||
          TargetName.nearmiss ||
          TargetName.auditComply ||
          TargetName.selfAssesment ||
          TargetName.majorFindings =>
            percentage.trim().startsWith('-') ||
                    percentage.trim().startsWith('0')
                ? context.colors.softGreenColor
                : context.colors.softRedColor,
          TargetName.production ||
          TargetName.settingRatio ||
          TargetName.spkAccuracy ||
          TargetName.ftt ||
          TargetName.fotp ||
          TargetName.sustainability =>
            percentage.trim().startsWith('-')
                ? context.colors.softRedColor
                : context.colors.softGreenColor,
          _ => AppColors.blackKMK,
        },
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          switch (targetName) {
            TargetName.labor ||
            TargetName.material ||
            TargetName.overhead ||
            TargetName.concp ||
            TargetName.costOvertime ||
            TargetName.accidentsMedium ||
            TargetName.accidentsSerious ||
            TargetName.accidentsFatality ||
            TargetName.nearmiss ||
            TargetName.auditComply ||
            TargetName.selfAssesment ||
            TargetName.majorFindings =>
              percentage.trim().startsWith('-') ||
                      percentage.trim().startsWith('0')
                  ? Icon(
                      Icons.arrow_drop_down_rounded,
                      color: context.colors.greenKMK,
                      size: 21,
                    )
                  : Icon(
                      Icons.arrow_drop_up_rounded,
                      color: context.colors.redKMK,
                      size: 21,
                    ),
            TargetName.production ||
            TargetName.settingRatio ||
            TargetName.spkAccuracy ||
            TargetName.ftt ||
            TargetName.fotp ||
            TargetName.sustainability =>
              percentage.trim().startsWith('-')
                  ? Icon(
                      Icons.arrow_drop_down_rounded,
                      color: context.colors.redKMK,
                      size: 21,
                    )
                  : Icon(
                      Icons.arrow_drop_up_rounded,
                      color: context.colors.greenKMK,
                      size: 21,
                    ),
            _ => const SizedBox(),
          },
          Text(
            percentage.replaceAll('-', '').trim(),
            style: TextStyle(
              color: switch (targetName) {
                TargetName.labor ||
                TargetName.material ||
                TargetName.overhead ||
                TargetName.concp ||
                TargetName.costOvertime ||
                TargetName.accidentsMedium ||
                TargetName.accidentsSerious ||
                TargetName.accidentsFatality ||
                TargetName.nearmiss ||
                TargetName.auditComply ||
                TargetName.selfAssesment ||
                TargetName.majorFindings =>
                  percentage.trim().startsWith('-') ||
                          percentage.trim().startsWith('0')
                      ? context.colors.greenKMK
                      : context.colors.redKMK,
                TargetName.production ||
                TargetName.settingRatio ||
                TargetName.spkAccuracy ||
                TargetName.ftt ||
                TargetName.fotp ||
                TargetName.sustainability =>
                  percentage.trim().startsWith('-')
                      ? context.colors.redKMK
                      : context.colors.greenKMK,
                _ => AppColors.blackKMK,
              },
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.02,
            ),
          ),
        ],
      ),
    );
  }
}
