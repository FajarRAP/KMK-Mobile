import 'package:flutter/material.dart';

import '../../../../core/configs/theme/app_colors.dart';

class NearMissCountCard extends StatelessWidget {
  const NearMissCountCard({
    super.key,
    required this.text,
    required this.value,
  });

  final String text;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.borderColor,
          width: .7,
        ),
        borderRadius: BorderRadius.circular(5),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: AppColors.neutral100KMKColor,
            ),
            height: 37,
            width: 37,
            child: Text(
              '${value}',
              style: const TextStyle(
                color: AppColors.blackKMK,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            text,
            style: const TextStyle(
              color: AppColors.blackKMK,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(),
          Container(
            decoration: const BoxDecoration(
              color: AppColors.greenKMK,
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(2),
            child: const Icon(
              Icons.check,
              color: Colors.white,
              size: 12,
            ),
          ),
        ],
      ),
    );
  }
}
