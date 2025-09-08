import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/health_and_safety/audit_compliance/presentation/widgets/progress_status_widget.dart';

class DetailInformationWidget extends StatelessWidget {
  const DetailInformationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderColor, width: 0.7),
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
        spacing: 20.h,
        children: [
          // Date
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  'Date',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.softGreyColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  '06/11/2025',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.blackKMK,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
          // Issue
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  'Issue',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.softGreyColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  "The polymer cutting machine's operational can be operated with one hand, however the standard requires two.",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.blackKMK,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
          // Action plan
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  'Action Plan',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.softGreyColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  "Repair operational button and daily inspection",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.blackKMK,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
          // Area index
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  'Area/Index',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.softGreyColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  'Plant D4',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.blackKMK,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
          // Deadline
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  'Deadline',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.softGreyColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  '09/11/2025',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.blackKMK,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
          // Action Status
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  'Action Status',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.softGreyColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                child: ProgressStatusWidget(
                  height: 33.h,
                  title: 'Done',
                  titleStyle: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                  backgroundColor: AppColors.greenKMK,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
