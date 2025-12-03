import 'package:flutter/material.dart';

import '../../../../core/configs/theme/app_colors.dart';

class BucketHeader extends StatelessWidget {
  const BucketHeader({
    super.key,
    required this.title,
    this.bucketColor,
  });

  final String title;
  final Color? bucketColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(8),
        ),
        color: bucketColor ?? AppColors.greyKMK,
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
