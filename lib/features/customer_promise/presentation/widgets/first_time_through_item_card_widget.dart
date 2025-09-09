import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/utils/number_util.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../domain/entities/first_time_through_detail_entity.dart';

class FirstTimeThroughItemCardWidget extends StatelessWidget {
  const FirstTimeThroughItemCardWidget({
    super.key,
    required this.firstTimeThroughDetail,
  });

  final FirstTimeThroughDetailEntity firstTimeThroughDetail;

  @override
  Widget build(BuildContext context) {
    final indicatorValue =
        firstTimeThroughDetail.result / firstTimeThroughDetail.plan;
    final formattedResult = NumberUtil.formatWithThousandsAndDecimal(
        '${firstTimeThroughDetail.result}');
    final formattedPlan = NumberUtil.formatWithThousandsAndDecimal(
        '${firstTimeThroughDetail.plan}');

    return GestureDetector(
      // onTap: () => context.pushNamed('ftt-detail'),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: AppColors.borderColor, width: 0.7.r),
          boxShadow: [
            BoxShadow(
              blurRadius: 25.r,
              color: Colors.black.withValues(alpha: 0.2),
            ),
            BoxShadow(
              blurRadius: 10.r,
              color: Colors.black.withValues(alpha: 0.05),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
                border: Border(
                  bottom: BorderSide(
                    color: AppColors.borderColor,
                    width: 0.5.h,
                  ),
                ),
              ),
              child: Text(
                firstTimeThroughDetail.name,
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
                            firstTimeThroughDetail.rate,
                            style: TextStyle(
                              fontSize: 30.sp,
                              color: AppColors.redKMK,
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
                            'Total ${firstTimeThroughDetail.name} / Total Production',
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
                                child: LinearProgressIndicator(
                                  backgroundColor:
                                      AppColors.linearProgressBgColor,
                                  minHeight: 14.h,
                                  borderRadius: BorderRadius.circular(20),
                                  value: indicatorValue,
                                  valueColor: const AlwaysStoppedAnimation(
                                    AppColors.redKMK,
                                  ),
                                ),
                              ),
                              Text(
                                '$formattedResult / $formattedPlan',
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
