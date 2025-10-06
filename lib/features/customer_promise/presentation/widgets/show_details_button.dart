import 'package:flutter/material.dart';

import '../../../../core/configs/theme/app_colors.dart';

class ShowDetailsButton extends StatelessWidget {
  const ShowDetailsButton({
    super.key,
    required this.isButtonPressed,
    required this.onPressed,
  });

  final bool isButtonPressed;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 32,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          overlayColor: AppColors.borderColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(8),
          ),
          side: const BorderSide(color: AppColors.primaryIdeasBlue, width: .7),
        ),
        child: Text(
          isButtonPressed ? 'Hide' : 'View Details',
          style: const TextStyle(
            color: AppColors.primaryIdeasBlue,
            fontSize: 12,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.02,
          ),
        ),
      ),
    );
  }
}
