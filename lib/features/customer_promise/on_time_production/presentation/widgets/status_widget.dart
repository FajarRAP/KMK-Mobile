import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';

class StatusWidget extends StatelessWidget {
  final String title;

  const StatusWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 77.w,
      height: 26.h,
      decoration: BoxDecoration(
        color: title == 'On Progress'
            ? AppColors.yellowKMK
            : AppColors.greenKMK,
        borderRadius: BorderRadius.circular(5.r),
      ),
      child: Center(
        child: Text(
          title,
          style: TextStyle(
            fontSize: 12.sp,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
