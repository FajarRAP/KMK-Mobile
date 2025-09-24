import 'package:flutter/material.dart';

import '../../../../core/configs/theme/app_colors.dart';

class LoginButton extends StatelessWidget {
  const LoginButton({
    super.key,
    this.width = double.infinity,
    this.height = 48,
    required this.title,
    this.onTap,
  });

  final double width;
  final double height;
  final String title;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: FilledButton(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          disabledForegroundColor: Colors.white,
          disabledBackgroundColor: AppColors.disabledColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          padding: EdgeInsets.zero,
        ),
        child: onTap == null
            ? Text(title)
            : Container(
                alignment: Alignment.center,
                height: double.infinity,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primaryPurple, AppColors.primaryBlue],
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(title),
              ),
      ),
    );
  }
}
