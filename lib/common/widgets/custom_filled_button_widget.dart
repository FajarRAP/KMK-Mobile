import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';

class CustomFilledButtonWidget extends StatelessWidget {
  final double width;
  final double height;
  final String title;
  final VoidCallback onTap;
  final bool enabled;
  final bool isLoading;

  const CustomFilledButtonWidget({
    super.key,
    this.width = double.infinity,
    this.height = 48,
    required this.title,
    required this.onTap,
    this.enabled = false,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: FilledButton(
        style: ButtonStyle(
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
          child: isLoading
              ? Center(
                  child: SizedBox.square(
                    dimension: 25.dg,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 3.5.dg,
                    ),
                  ),
                )
              : Align(alignment: Alignment.center, child: Text(title)),
        ),
      ),
    );
  }
}
