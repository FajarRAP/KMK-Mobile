import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/utils/number_util.dart';
import '../../../../core/configs/theme/app_colors.dart';

class FttDetailItemWidget extends StatelessWidget {
  const FttDetailItemWidget({
    super.key,
    required this.title,
    required this.rate,
    required this.result,
    required this.plan,
    required this.hasCard,
    this.isInBuilding = false,
  });

  final String title;
  final String rate;
  final num result;
  final num plan;
  final bool hasCard;
  final bool isInBuilding;

  @override
  Widget build(BuildContext context) {
    if (!hasCard) {
      return GestureDetector(
        onTap: isInBuilding ? () {} : () => context.pushNamed('ftt-detail'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 14.sp,
                color: AppColors.blackKMK,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.03,
              ),
            ),
            SizedBox(height: 15.h),
            // Total
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    rate,
                    style: TextStyle(
                      fontSize: 30.sp,
                      color: AppColors.yellowKMK,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.03,
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Column(
                    spacing: 5.h,
                    children: [
                      Text(
                        '${isInBuilding ? '' : 'Total'} A-Grade / Total Production',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.blackKMK,
                          fontWeight: FontWeight.w400,
                          letterSpacing: -0.03,
                        ),
                      ),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 225.w,
                            child: LinearProgressIndicator(
                              backgroundColor: AppColors.linearProgressBgColor,
                              minHeight: 14.h,
                              borderRadius: BorderRadius.circular(20),
                              value: result / plan,
                              valueColor: const AlwaysStoppedAnimation(
                                AppColors.yellowKMK,
                              ),
                            ),
                          ),
                          Text(
                            '${NumberUtil.formatWithThousandsAndDecimal(result.toString())} / ${NumberUtil.formatWithThousandsAndDecimal(plan.toString())}',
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
                ),
              ],
            ),
          ],
        ),
      );
    } else {
      return GestureDetector(
        onTap: () => context.pushNamed('ftt-detail'),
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
                  title,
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
                              rate,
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
                              'Total $title / Total Production',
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
                                    value: result / plan,
                                    valueColor: const AlwaysStoppedAnimation(
                                      AppColors.redKMK,
                                    ),
                                  ),
                                ),
                                Text(
                                  '${NumberUtil.formatWithThousandsAndDecimal(result.toString())} / ${NumberUtil.formatWithThousandsAndDecimal(plan.toString())}',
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
}
