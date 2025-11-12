import 'package:flutter/material.dart';

import '../../../../../../common/utils/map_color_util.dart';
import '../../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../../core/presentation/widgets/animated_linear_progress_indicator.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../domain/entities/quality_report_entity.dart';

class FirstTimeThroughItemWidget extends StatelessWidget {
  const FirstTimeThroughItemWidget({
    super.key,
    this.onTap,
    required this.qualityReport,
    required this.threshold,
    required this.title,
  });

  final void Function()? onTap;
  final QualityReportEntity qualityReport;
  final ThresholdEntity threshold;
  final String title;

  @override
  Widget build(BuildContext context) {
    final resultStr = '${qualityReport.result}';
    final planStr = '${qualityReport.plan}';
    final color = MapColorUtil.instance.mapColor(qualityReport.rate, threshold);

    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: context.colors.resultTextColor,
              letterSpacing: -0.03,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: Text(
                  qualityReport.rate,
                  style: TextStyle(
                    color: color == context.colors.greyKMK
                        ? context.colors.resultTextColor
                        : color,
                    letterSpacing: -0.03,
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Column(
                  spacing: 5,
                  children: [
                    Text(
                      'Total A-Grade / Total Production',
                      style: TextStyle(
                        color: context.colors.resultTextColor,
                        letterSpacing: -0.03,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 225,
                          child: AnimatedLinearProgressIndicator(
                            color: color,
                            result: resultStr,
                            target: planStr,
                          ),
                        ),
                        Text(
                          '${resultStr.toThousandSeparator} / ${planStr.toThousandSeparator}',
                          style: const TextStyle(
                            color: Colors.white,
                            letterSpacing: -0.03,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
