import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kmk/core/configs/assets/app_vectors.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';

class PercentageRateWidget extends StatelessWidget {
  final String percentage;

  const PercentageRateWidget({super.key, required this.percentage});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 1),
      decoration: BoxDecoration(
        color: AppColors.softGreenColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        spacing: 2,
        children: [
          SvgPicture.asset(AppVectors.increasedRateIcon),
          Text(
            percentage,
            style: const TextStyle(
              color: AppColors.darkGreenColor,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
