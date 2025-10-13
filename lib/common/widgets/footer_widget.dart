import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';

import '../../core/shared/shared_methods.dart';

class FooterWidget extends StatelessWidget {
  final String text;

  const FooterWidget({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44.h,
      color: context.colors.titleColor,
      child: Center(
        child: Text.rich(
          TextSpan(
            children: [
              const TextSpan(
                text: 'INFORMATION | ',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.softGreyColor,
                  fontSize: 10,
                  letterSpacing: -0.02,
                ),
              ),
              TextSpan(
                text: text,
                style: const TextStyle(
                  fontWeight: FontWeight.w400,
                  color: AppColors.softGreyColor,
                  fontSize: 10,
                  letterSpacing: -0.02,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
