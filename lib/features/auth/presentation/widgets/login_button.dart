import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/shared/shared_methods.dart';

class LoginButton extends StatelessWidget {
  const LoginButton({
    super.key,
    required this.title,
    required this.onTap,
    required this.isLoading,
    required this.isEnabled,
  });

  final String title;
  final VoidCallback? onTap;
  final bool isLoading;
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
          alignment: Alignment.center,
          width: double.infinity,
          height: 48.h,
          decoration: isEnabled
              ? BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primaryPurple, AppColors.primaryBlue],
                  ),
                  borderRadius: BorderRadius.circular(4.r),
                )
              : BoxDecoration(
                  color: context.colors.buttonDisabledColor,
                  borderRadius: BorderRadius.circular(4.r),
                ),
          child: isLoading
              ? const SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 3.5,
                  ),
                )
              : Text(
                  title,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                  ),
                )),
    );
  }
}
