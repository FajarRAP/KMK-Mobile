import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/utils/map_color_util.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/presentation/widgets/animated_linear_progress_indicator.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/quality_report_detail_entity.dart';

class FirstTimeThroughItemCardWidget extends StatelessWidget {
  const FirstTimeThroughItemCardWidget({
    super.key,
    this.onTap,
    required this.qualityReportDetail,
    required this.thresholds,
  });

  final void Function()? onTap;
  final QualityReportDetailEntity qualityReportDetail;
  final List<ThresholdEntity> thresholds;

  @override
  Widget build(BuildContext context) {
    final resultStr = '${qualityReportDetail.result}';
    final planStr = '${qualityReportDetail.plan}';
    final color = thresholds.isEmpty
        ? context.colors.greyKMK
        : MapColorUtil.instance.mapColor(
            qualityReportDetail.rate,
            thresholds
                .firstWhere((e) => e.thresholdName.toLowerCase() == 'ftt'));

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: context.colors.borderColor,
            width: 0.7.r,
          ),
          boxShadow: cardBoxShadow,
          color: context.colors.cardSurfaceSoft,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 10.w,
                vertical: 4.h,
              ),
              decoration: BoxDecoration(
                color: context.colors.cardSurfaceSoft,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(10),
                ),
                border: Border(
                  bottom: BorderSide(
                    color: context.colors.borderColor,
                    width: 0.5.h,
                  ),
                ),
              ),
              child: Text(
                qualityReportDetail.name,
                style: TextStyle(
                  color: context.colors.onSurface,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.02,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(5.w, 15.h, 5.w, 14.h),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(left: 15.w),
                          child: Text(
                            qualityReportDetail.rate,
                            style: TextStyle(
                              fontSize: 30.sp,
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
                        spacing: 5.h,
                        children: [
                          Text(
                            'Total ${qualityReportDetail.name} / Total Production',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: context.colors.onSurface,
                              fontWeight: FontWeight.w400,
                              letterSpacing: -0.03,
                            ),
                          ),
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox(
                                width: 205.w,
                                child: AnimatedLinearProgressIndicator(
                                  result: resultStr,
                                  target: planStr,
                                  color: color,
                                ),
                              ),
                              Text(
                                '${resultStr.toThousandSeparator} / ${planStr.toThousandSeparator}',
                                style: TextStyle(
                                  fontSize: 12.sp,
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
