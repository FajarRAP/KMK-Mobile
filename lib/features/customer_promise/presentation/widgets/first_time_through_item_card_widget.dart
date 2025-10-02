import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/utils/map_color_util.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/presentation/widgets/animated_linear_progress_indicator.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/quality_report_detail_entity.dart';
import '../bloc/customer_promise_bloc.dart';

class FirstTimeThroughItemCardWidget extends StatelessWidget {
  const FirstTimeThroughItemCardWidget({
    super.key,
    this.onTap,
    required this.qualityReportDetail,
  });

  final void Function()? onTap;
  final QualityReportDetailEntity qualityReportDetail;

  @override
  Widget build(BuildContext context) {
    final resultStr = '${qualityReportDetail.result}';
    final planStr = '${qualityReportDetail.plan}';

    return BlocBuilder<CustomerPromiseBloc, CustomerPromiseState>(
      buildWhen: (previous, current) => current is FetchFirstTimeThrough,
      builder: (context, state) {
        final color = switch (state) {
          final FetchFirstTimeThroughLoaded s => MapColorUtil.mapColor(
              qualityReportDetail.rate,
              s.thresholds.firstWhere((e) =>
                  e.category.toLowerCase() == 'ftt' &&
                  e.category.toLowerCase() == 'ftt')),
          _ => AppColors.greyKMK,
        };

        return GestureDetector(
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(color: AppColors.borderColor, width: 0.7.r),
              boxShadow: cardBoxShadow,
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
                    color: Colors.white,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(10),
                    ),
                    border: Border(
                      bottom: BorderSide(
                        color: AppColors.borderColor,
                        width: 0.5.h,
                      ),
                    ),
                  ),
                  child: Text(
                    qualityReportDetail.name,
                    style: TextStyle(
                      color: AppColors.blackKMK,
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
                                  color: color,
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
                                  color: AppColors.blackKMK,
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
      },
    );
  }
}
