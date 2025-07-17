import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';

class FttByOrganizationWidget extends StatelessWidget {
  final String organizationId;

  const FttByOrganizationWidget({super.key, required this.organizationId});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderColor, width: 0.7.dg),
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 4),
            blurRadius: 50.r,
            color: Colors.black.withValues(alpha: 0.07),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            decoration: const BoxDecoration(
              color: AppColors.yellowKMK,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
            ),
            child: Text(
              organizationId,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(10.w, 20.h, 10.w, 10.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildFttCategory(),
                SizedBox(height: 20.h),
                _buildBottomCategory(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Column _buildBottomCategory() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Bottom',
          style: TextStyle(
            fontSize: 14.sp,
            color: AppColors.blackKMK,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.03,
          ),
        ),
        SizedBox(height: 21.h),
        Row(
          children: [
            Expanded(
              child: Text(
                '97.70%',
                style: TextStyle(
                  fontSize: 30.sp,
                  color: AppColors.yellowKMK,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.03,
                ),
              ),
            ),
            Column(
              spacing: 5.h,
              children: [
                Text(
                  'Total A-Grade / Total Production',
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
                        value: 0.9770,
                        valueColor: const AlwaysStoppedAnimation(
                          AppColors.yellowKMK,
                        ),
                      ),
                    ),
                    Text(
                      '357,312 / 367,259',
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
        SizedBox(height: 26.h),
        Container(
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
                  'Bottom Rework',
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
                              '0.70%',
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
                              'Total Bottom Rework / Total Production',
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
                                    value: 0.007,
                                    valueColor: const AlwaysStoppedAnimation(
                                      AppColors.redKMK,
                                    ),
                                  ),
                                ),
                                Text(
                                  '753 / 6,650',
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
        SizedBox(height: 10.h),
        Container(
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
                  'Bottom C-Grade',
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
                              '1.60%',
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
                              'Total Bottom C-Grade / Total Production',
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
                                    value: 0.016,
                                    valueColor: const AlwaysStoppedAnimation(
                                      AppColors.redKMK,
                                    ),
                                  ),
                                ),
                                Text(
                                  '839 / 6,650',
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
      ],
    );
  }

  Column _buildFttCategory() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'First Time Through (FTT)',
          style: TextStyle(
            fontSize: 14.sp,
            color: AppColors.blackKMK,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.03,
          ),
        ),
        SizedBox(height: 21.h),
        // Total
        Row(
          children: [
            Expanded(
              child: Text(
                '92.31%',
                style: TextStyle(
                  fontSize: 30.sp,
                  color: AppColors.yellowKMK,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.03,
                ),
              ),
            ),
            Column(
              spacing: 5.h,
              children: [
                Text(
                  'Total A-Grade / Total Production',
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
                        value: 0.9231,
                        valueColor: const AlwaysStoppedAnimation(
                          AppColors.yellowKMK,
                        ),
                      ),
                    ),
                    Text(
                      '339,012 / 367,259',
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
        SizedBox(height: 26.h),

        Container(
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
                  'FG Rework',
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
                              '7.16%',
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
                              'Total FG Rework / Total Production',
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
                                    value: 0.0716,
                                    valueColor: const AlwaysStoppedAnimation(
                                      AppColors.redKMK,
                                    ),
                                  ),
                                ),
                                Text(
                                  '26,292 / 367,259',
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
        SizedBox(height: 10.h),

        Container(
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
                  'FG B-Grade',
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
                              '0.50%',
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
                              'Total FG B-Grade / Total Production',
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
                                    value: 0.005,
                                    valueColor: const AlwaysStoppedAnimation(
                                      AppColors.redKMK,
                                    ),
                                  ),
                                ),
                                Text(
                                  '1826 / 367,259',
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
        SizedBox(height: 10.h),

        Container(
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
                  'FG C-Grade',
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
                              '0.04%',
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
                              'Total FG C-Grade / Total Production',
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
                                    value: 0.0004,
                                    valueColor: const AlwaysStoppedAnimation(
                                      AppColors.redKMK,
                                    ),
                                  ),
                                ),
                                Text(
                                  '65 / 367,259',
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
      ],
    );
  }
}
