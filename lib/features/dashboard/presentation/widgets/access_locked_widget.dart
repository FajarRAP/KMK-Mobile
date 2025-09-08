import 'package:flutter/material.dart';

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
        child: const Center(child: Icon(Icons.lock, color: Colors.white)),
      ),
    );
  }
}
