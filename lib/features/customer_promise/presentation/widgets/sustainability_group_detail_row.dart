import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/shared/shared_methods.dart';

class SustainabilityGroupDetailRow extends StatelessWidget {
  const SustainabilityGroupDetailRow({
    super.key,
    required this.title,
    required this.value,
  });

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: AppColors.blackKMK,
          ),
        ),
        Text(
          value.toThousandSeparator,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.blackKMK,
          ),
        ),
      ],
    );
  }
}
