import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/health_and_safety/audit_compliance/presentation/widgets/detail_information_widget.dart';

class TitleCardWidget extends StatelessWidget {
  const TitleCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(10.w, 20.h, 10.w, 25.h),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(width: 0.7.dg, color: AppColors.borderColor),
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
              border: Border(bottom: BorderSide(color: AppColors.borderColor)),
            ),
            child: Text(
              'K1 - Information',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.blackKMK,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(10.w, 15.h, 10.w, 18.h),
            child: Column(
              spacing: 15.h,
              children: [DetailInformationWidget(), DetailInformationWidget()],
            ),
          ),
        ],
      ),
    );
  }
}
