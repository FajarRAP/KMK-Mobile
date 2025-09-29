import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/configs/theme/app_colors.dart';

class AccessLockedWidget extends StatelessWidget {
  const AccessLockedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: AppColors.blackKMK.withValues(alpha: 0.5),
        ),
        alignment: Alignment.topRight,
        padding: EdgeInsets.only(right: 12.w, top: 3.h),
        child: Icon(
          Icons.lock_outline_rounded,
          color: Colors.white,
          size: 18.dg,
        ),
      ),
    );
  }
}
