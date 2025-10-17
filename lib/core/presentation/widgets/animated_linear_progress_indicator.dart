import 'package:flutter/material.dart';

import '../../../common/utils/number_util.dart';
import '../../configs/theme/app_colors.dart';
import '../../shared/shared_methods.dart';

class AnimatedLinearProgressIndicator extends StatelessWidget {
  const AnimatedLinearProgressIndicator({
    super.key,
    required this.result,
    required this.target,
    this.color,
  });

  final String result;
  final String target;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      builder: (context, value, child) {
        return LinearProgressIndicator(
          backgroundColor: AppColors.linearProgressBgColor,
          borderRadius: BorderRadius.circular(20),
          minHeight: 14,
          value: value,
          valueColor: AlwaysStoppedAnimation(color ?? AppColors.greyKMK),
        );
      },
      curve: Curves.easeOut,
      duration: const Duration(milliseconds: 800),
      tween: Tween<double>(
        begin: 0.0,
        end: target == '0'
            ? result.toDouble
            : NumberUtil.calculateDecimalRatio(result, target),
      ),
    );
  }
}
