import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/configs/theme/app_colors.dart';

class GroupCardWidget extends StatefulWidget {
  const GroupCardWidget({super.key});

  @override
  State<GroupCardWidget> createState() => _GroupCardWidgetState();
}

class _GroupCardWidgetState extends State<GroupCardWidget> {
  bool isTableAppeared = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(5.w, 0, 5.w, 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderColor, width: 0.7.dg),
        borderRadius: BorderRadius.circular(10.r),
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
          // Group name
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppColors.borderColor, width: 0.5.h),
              ),
            ),
            child: Text(
              'Injury / Illness Rate',
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(10.w, 15.h, 10.w, 10.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Rate, Actual, Target
                Padding(
                  padding: EdgeInsets.only(left: 10.w, right: 22.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Rate
                      Text(
                        '100.00%',
                        style: TextStyle(
                          fontSize: 30.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.blackKMK,
                        ),
                      ),
                      // Actual
                      Column(
                        spacing: 8.h,
                        children: [
                          Text(
                            'Actual',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.blackKMK,
                            ),
                          ),
                          Text(
                            '0',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.greenKMK,
                            ),
                          ),
                        ],
                      ),
                      // Target
                      Column(
                        spacing: 8.h,
                        children: [
                          Text(
                            'Target',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.blackKMK,
                            ),
                          ),
                          Text(
                            '0.15',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.blackKMK,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 15.h),
                if (isTableAppeared) ...[
                  SizedBox(height: 5.h),
                  _buildDetails(),
                  SizedBox(height: 20.h),
                ],
                // Button view details
                SizedBox(
                  height: 32.h,
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        isTableAppeared = !isTableAppeared;
                      });
                    },
                    style: OutlinedButton.styleFrom(
                      overlayColor: AppColors.borderColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(8.r),
                      ),
                      side: BorderSide(
                        color: AppColors.primaryIdeasBlue,
                        width: 0.7.w,
                      ),
                    ),
                    child: Text(
                      isTableAppeared ? 'Hide' : 'View Details',
                      style: TextStyle(
                        color: AppColors.primaryIdeasBlue,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.02,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetails() {
    final List<Map<String, dynamic>> details = [
      {'detail': 'Number of Accidents', 'value': 0},
      {'detail': 'Minor', 'value': 0},
      {'detail': 'Medium', 'value': 0},
      {'detail': 'Serious', 'value': 0},
      {'detail': 'Number of Employee', 'value': 0},
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.w),
      child: Column(
        spacing: 15.h,
        children: List.generate(5, (index) {
          final String detail = details[index]['detail'];
          final int value = details[index]['value'];

          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                detail,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.blackKMK,
                ),
              ),
              Text(
                value.toString(),
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.blackKMK,
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
