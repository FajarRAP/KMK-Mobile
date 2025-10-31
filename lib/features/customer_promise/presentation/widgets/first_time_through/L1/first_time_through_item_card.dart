import 'package:flutter/material.dart';

import '../../../../../../common/utils/map_color_util.dart';
import '../../../../../../core/configs/constants/constants.dart';
import '../../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../../core/presentation/widgets/animated_linear_progress_indicator.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../domain/entities/quality_report_detail_entity.dart';

class FirstTimeThroughItemCardWidget extends StatelessWidget {
  const FirstTimeThroughItemCardWidget({
    super.key,
    this.onTap,
    required this.qualityReportDetail,
    required this.threshold,
  });

  final void Function()? onTap;
  final QualityReportDetailEntity qualityReportDetail;
  final ThresholdEntity threshold;

  @override
  Widget build(BuildContext context) {
    final resultStr = '${qualityReportDetail.result}';
    final planStr = '${qualityReportDetail.plan}';
    final color =
        MapColorUtil.instance.mapColor(qualityReportDetail.rate, threshold);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: context.colors.borderColor,
            width: .7,
          ),
          borderRadius: BorderRadius.circular(10),
          boxShadow: cardBoxShadow,
          color: context.colors.cardSurfaceSoft,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(10),
                ),
                color: context.colors.cardSurfaceSoft,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 4,
              ),
              child: Text(
                qualityReportDetail.name,
                style: TextStyle(
                  color: context.colors.onSurface,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.02,
                ),
              ),
            ),
            Divider(
              color: context.colors.borderColor,
              height: 1,
              thickness: .5,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 5,
                vertical: 15,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 15),
                          child: Text(
                            qualityReportDetail.rate,
                            style: TextStyle(
                              fontSize: 30,
                              color: color == context.colors.greyKMK
                                  ? context.colors.resultTextColor
                                  : color,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.03,
                            ),
                          ),
                        ),
                      ),
                      Column(
                        spacing: 5,
                        children: [
                          Text(
                            'Total ${qualityReportDetail.name} / Total Production',
                            style: TextStyle(
                              fontSize: 12,
                              color: context.colors.onSurface,
                              fontWeight: FontWeight.w400,
                              letterSpacing: -0.03,
                            ),
                          ),
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox(
                                width: 205,
                                child: AnimatedLinearProgressIndicator(
                                  result: resultStr,
                                  target: planStr,
                                  color: color,
                                ),
                              ),
                              Text(
                                '${resultStr.toThousandSeparator} / ${planStr.toThousandSeparator}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: -0.03,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
