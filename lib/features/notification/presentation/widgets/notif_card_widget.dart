import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradient_borders/gradient_borders.dart';

import '../../../../core/configs/theme/app_colors.dart';

class NotifCardWidget extends StatelessWidget {
  final String title;
  final String description;
  final String receivedDate;
  final bool isNew;

  const NotifCardWidget({
    super.key,
    required this.title,
    required this.description,
    required this.receivedDate,
    this.isNew = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(10.w, 10.h, 10.h, 0),
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: isNew ? AppColors.notifBgColor : Colors.white,
        border: isNew
            ? GradientBoxBorder(
                gradient: const LinearGradient(
                  colors: [AppColors.primaryPurple, AppColors.primaryBlue],
                ),
                width: (1.5).r,
              )
            : Border.all(width: (0.5).r, color: AppColors.outlinedNotifColor),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        spacing: 13.h,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: isNew
                      ? AppColors.primaryIdeasBlue
                      : AppColors.blackKMK,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                receivedDate,
                style: TextStyle(
                  fontSize: 11.sp,
                  color: AppColors.dateColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          Text(
            description,
            style: TextStyle(fontSize: 14.sp, color: AppColors.blackKMK),
          ),
        ],
      ),
    );
  }
}
