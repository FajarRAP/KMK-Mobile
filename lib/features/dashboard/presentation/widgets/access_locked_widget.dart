import 'package:flutter/material.dart';

import '../../../../core/configs/theme/app_colors.dart';

class AccessLockedWidget extends StatelessWidget {
  const AccessLockedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        alignment: Alignment.topRight,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: AppColors.blackKMK.withValues(alpha: 0.5),
        ),
        padding: const EdgeInsets.only(right: 12, top: 8),
        child: const Icon(
          Icons.lock_outline_rounded,
          color: Colors.white,
          size: 18,
        ),
      ),
    );
  }
}
