import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/utils/map_color_util.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/presentation/widgets/animated_linear_progress_indicator.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/quality_report_entity.dart';
import '../bloc/customer_promise_bloc.dart';

class FirstTimeThroughItemWidget extends StatelessWidget {
  const FirstTimeThroughItemWidget({
    super.key,
    this.onTap,
    required this.qualityReport,
    required this.title,
  });

  final void Function()? onTap;
  final QualityReportEntity qualityReport;
  final String title;

  @override
  Widget build(BuildContext context) {
    final resultStr = '${qualityReport.result}';
    final planStr = '${qualityReport.plan}';

    return BlocBuilder<CustomerPromiseBloc, CustomerPromiseState>(
      buildWhen: (previous, current) => current is FetchFirstTimeThrough,
      builder: (context, state) {
        final color = switch (state) {
          final FetchFirstTimeThroughLoaded s => MapColorUtil.mapColor(
              qualityReport.rate,
              s.thresholds.firstWhere((e) =>
                  e.category.toLowerCase() == 'ftt' &&
                  e.category.toLowerCase() == 'ftt')),
          _ => AppColors.greyKMK,
        };

        return GestureDetector(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: AppColors.blackKMK,
                  letterSpacing: -0.03,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 15.h),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(
                      qualityReport.rate,
                      style: TextStyle(
                        color: color,
                        letterSpacing: -0.03,
                        fontSize: 30.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Column(
                      spacing: 5.h,
                      children: [
                        Text(
                          'Total $title / Total Production',
                          style: TextStyle(
                            color: AppColors.blackKMK,
                            letterSpacing: -0.03,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              width: 225.w,
                              child: AnimatedLinearProgressIndicator(
                                color: color,
                                result: resultStr,
                                target: planStr,
                              ),
                            ),
                            Text(
                              '${resultStr.toThousandSeparator} / ${planStr.toThousandSeparator}',
                              style: TextStyle(
                                color: Colors.white,
                                letterSpacing: -0.03,
                                fontSize: 12.sp,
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
      },
    );
  }
}
