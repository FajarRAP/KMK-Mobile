import 'package:flutter/material.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';

class CustomFilledButtonWidget extends StatelessWidget {
  final double width;
  final double height;
  final String title;
  final VoidCallback onTap;
  final bool enabled;

  const CustomFilledButtonWidget({
    super.key,
    this.width = double.infinity,
    this.height = 48,
    required this.title,
    required this.onTap,
    this.enabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: FilledButton(
        style: ButtonStyle(
          // backgroundColor: WidgetStatePropertyAll(AppColors.disabledColor),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          ),
          textStyle: const WidgetStatePropertyAll(
            TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          padding: const WidgetStatePropertyAll(EdgeInsets.zero),
        ),
        onPressed: onTap,
        child: Ink(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            color: !enabled ? AppColors.disabledColor : null,
            gradient: enabled
                ? const LinearGradient(
                    colors: [AppColors.primaryPurple, AppColors.primaryBlue],
                  )
                : null,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Align(alignment: Alignment.center, child: Text(title)),
        ),
      ),
    );
  }
}
