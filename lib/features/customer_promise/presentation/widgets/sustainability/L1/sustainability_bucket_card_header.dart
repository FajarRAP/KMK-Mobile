import 'package:flutter/material.dart';

import '../../../../../../core/presentation/widgets/animated_linear_progress_indicator.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../domain/entities/bucket_entity.dart';

class SustainabilityBucketCardHeader extends StatelessWidget {
  const SustainabilityBucketCardHeader({
    super.key,
    required this.bucket,
    this.color,
  });

  final BucketEntity bucket;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(5),
          child: Text(
            bucket.name,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: context.colors.resultTextColor,
            ),
          ),
        ),
        Row(
          children: [
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Text(
                  bucket.rate == '...' ? '0%' : bucket.rate,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                    color: color == context.colors.greyKMK
                        ? context.colors.resultTextColor
                        : color,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 6,
              child: AnimatedLinearProgressIndicator(
                color: color,
                result: '${bucket.rate.removePercentToDouble}',
                target: '100',
              ),
            ),
          ],
        ),
      ],
    );
  }
}
