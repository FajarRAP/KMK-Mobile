import 'package:flutter/material.dart';

import '../../../../../../core/shared/shared_methods.dart';

class SustainabilityGroupDetailRow extends StatelessWidget {
  const SustainabilityGroupDetailRow({
    super.key,
    required this.title,
    required this.value,
  });

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: context.colors.resultTextColor,
          ),
        ),
        Text(
          value.toThousandSeparator,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: context.colors.resultTextColor,
          ),
        ),
      ],
    );
  }
}
