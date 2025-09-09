import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/utils/number_util.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../domain/entities/first_time_through_entity.dart';

class FirstTimeThroughItemWidget extends StatelessWidget {
  const FirstTimeThroughItemWidget({
    super.key,
    required this.firstTimeThrough,
  });

  final FirstTimeThroughEntity firstTimeThrough;

  @override
  Widget build(BuildContext context) {
    final indicatorValue = firstTimeThrough.result / firstTimeThrough.plan;
    final formattedResult =
        NumberUtil.formatWithThousandsAndDecimal('${firstTimeThrough.result}');
    final formattedPlan =
        NumberUtil.formatWithThousandsAndDecimal('${firstTimeThrough.plan}');
        
    return GestureDetector(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            firstTimeThrough.rate,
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
                  firstTimeThrough.rate,
                  style: TextStyle(
                    color: AppColors.yellowKMK,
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
                      firstTimeThrough.rate,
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
                          child: LinearProgressIndicator(
                            backgroundColor: AppColors.linearProgressBgColor,
                            borderRadius: BorderRadius.circular(20),
                            minHeight: 14.h,
                            value: indicatorValue,
                            valueColor: const AlwaysStoppedAnimation(
                              AppColors.yellowKMK,
                            ),
                          ),
                        ),
                        Text(
                          '$formattedResult / $formattedPlan',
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
  }
}
