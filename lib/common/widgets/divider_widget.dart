import 'package:flutter/material.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';

class DividerWidget extends StatelessWidget {
  const DividerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 0.8,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.white, AppColors.disabledColor, Colors.white],
        ),
      ),
    );
  }
}
