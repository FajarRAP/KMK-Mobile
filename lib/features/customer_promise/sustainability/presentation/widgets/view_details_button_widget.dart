import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';

class ViewDetailsButtonWidget extends StatelessWidget {
  final bool isButtonPressed;
  final VoidCallback onPressed;

  const ViewDetailsButtonWidget({
    super.key,
    required this.isButtonPressed,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 32.h,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          overlayColor: AppColors.borderColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(8.r),
          ),
          side: BorderSide(color: AppColors.primaryIdeasBlue, width: 0.7.w),
        ),
        child: Text(
          isButtonPressed ? 'Hide' : 'View Details',
          style: TextStyle(
            color: AppColors.primaryIdeasBlue,
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.02,
          ),
        ),
      ),
    );
  }
}
