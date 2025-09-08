import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/configs/theme/app_colors.dart';

class TypeCardWidget extends StatelessWidget {
  final String typeName, rate, actual, target;

  const TypeCardWidget({
    super.key,
    required this.typeName,
    required this.rate,
    required this.actual,
    required this.target,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(width: 0.7.r, color: AppColors.borderColor),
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
      child: GestureDetector(
        onTap: () => context.pushNamed(
          'cost-of-defect-detail',
          queryParameters: {'typeName': typeName},
        ),
        child: Container(
          color: Colors.transparent,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Type name
              Container(
                padding: EdgeInsets.fromLTRB(10.w, 4.h, 10.w, 4.h),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      width: 0.5.h,
                      color: AppColors.borderColor,
                    ),
                  ),
                ),
                child: Text(
                  typeName,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackKMK,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(10.w, 10.h, 30.w, 15.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // Rate,
                    Column(
                      spacing: 15.h,
                      children: [
                        Text(
                          'Rate',
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.blackKMK,
                          ),
                        ),
                        Text(
                          rate,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.blackKMK,
                          ),
                        ),
                      ],
                    ),
                    // Actual target,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 5.h,
                      children: [
                        Text(
                          'HFPA A Grade / Total HFPA',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: AppColors.blackKMK,
                            fontWeight: FontWeight.w400,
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
                                value: 0,
                                valueColor: const AlwaysStoppedAnimation(
                                  AppColors.yellowKMK,
                                ),
                              ),
                            ),
                            Text(
                              '\$$actual/ \$$target',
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
