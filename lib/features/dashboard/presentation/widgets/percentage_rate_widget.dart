import 'package:flutter/material.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';

class PercentageRateWidget extends StatelessWidget {
  final String percentage;

  const PercentageRateWidget({super.key, required this.percentage});

  @override
  Widget build(BuildContext context) {
    return Container(
      // padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 1),
      padding: const EdgeInsets.only(right: 6),
      decoration: BoxDecoration(
        color: percentage.trim().startsWith('-')
            ? AppColors.softRedColor
            : AppColors.softGreenColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        // spacing: 2,
        children: [
          // SvgPicture.asset(AppVectors.increasedRateIcon),
          percentage.trim().startsWith('-')
              ? const Icon(
                  Icons.arrow_drop_down_rounded,
                  color: AppColors.darkRedColor,
                  size: 21,
                )
              : const Icon(
                  Icons.arrow_drop_up_rounded,
                  color: AppColors.darkGreenColor,
                  size: 21,
                ),
          Text(
            percentage.replaceAll('-', '').trim(),
            style: TextStyle(
              color: percentage.trim().startsWith('-')
                  ? AppColors.darkRedColor
                  : AppColors.darkGreenColor,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.02,
            ),
          ),
        ],
      ),
    );
  }
}
