import 'package:flutter/material.dart';

import '../../../../../../core/presentation/widgets/animated_linear_progress_indicator.dart';
import '../../../../../../core/shared/shared_methods.dart';

class FirstTimeThroughDetailItem extends StatelessWidget {
  const FirstTimeThroughDetailItem({
    super.key,
    required this.title,
    required this.rate,
    required this.dataType,
    required this.result,
    required this.plan,
    required this.rateColor,
  });

  final String title;
  final String rate;
  final String dataType;
  final num result;
  final num plan;
  final Color rateColor;

  @override
  Widget build(BuildContext context) {
    final resultStr = '$result';
    final planStr = '$plan';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 14,
            color: context.colors.resultTextColor,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.03,
          ),
        ),
        const SizedBox(height: 15),
        // Total
        Row(
          children: [
            Expanded(
              flex: 3,
              child: Text(
                rate,
                style: TextStyle(
                  fontSize: 30,
                  color: rateColor == context.colors.greyKMK
                      ? context.colors.resultTextColor
                      : rateColor,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.03,
                ),
              ),
            ),
            Expanded(
              flex: 4,
              child: Column(
                spacing: 5,
                children: [
                  Text(
                    '${dataType} / Total Production',
                    style: TextStyle(
                      fontSize: 14,
                      color: context.colors.resultTextColor,
                      fontWeight: FontWeight.w400,
                      letterSpacing: -0.03,
                    ),
                  ),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      AnimatedLinearProgressIndicator(
                        color: rateColor,
                        result: resultStr,
                        target: planStr,
                      ),
                      Text(
                        '${resultStr.toThousandSeparator} / ${planStr.toThousandSeparator}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          letterSpacing: -0.03,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
