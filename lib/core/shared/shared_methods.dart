import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kmk/core/configs/assets/app_vectors.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';

Future<void> showCustomSnackbar(BuildContext context, String message) async {
  await Flushbar(
    margin: const EdgeInsets.all(8),
    borderRadius: BorderRadius.circular(8),
    flushbarPosition: FlushbarPosition.TOP,
    icon: SvgPicture.asset(AppVectors.alertIcon),
    padding: EdgeInsets.fromLTRB(16.w, 14.h, 10.w, 14.h),
    backgroundColor: AppColors.notifErrorColor,
    dismissDirection: FlushbarDismissDirection.HORIZONTAL,
    messageText: Text(
      message,
      style: TextStyle(
        color: AppColors.neutral100KMKColor,
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.03,
      ),
    ),
    duration: const Duration(seconds: 2),
  ).show(context);
}
