import 'package:flutter/material.dart';

import '../../../common/utils/number_util.dart';
import '../../shared/shared_methods.dart';

class AnimatedLinearProgressIndicator extends StatelessWidget {
  const AnimatedLinearProgressIndicator({
    super.key,
    required this.result,
    required this.target,
    this.color,
    this.end,
  });

  final String result;
  final String target;
  final Color? color;
  final double? end;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      builder: (context, value, child) {
        return LinearProgressIndicator(
          backgroundColor: context.colors.linearProgressBgColor,
          borderRadius: BorderRadius.circular(20),
          minHeight: 14,
          value: value,
          valueColor: AlwaysStoppedAnimation(color ?? context.colors.greyKMK),
        );
      },
      curve: Curves.easeOut,
      duration: const Duration(milliseconds: 800),
      tween: Tween<double>(
        begin: 0.0,
        end: target == '0'
            ? result.toDouble
            : end ?? NumberUtil.calculateDecimalRatio(result, target),
      ),
    );
  }
}
