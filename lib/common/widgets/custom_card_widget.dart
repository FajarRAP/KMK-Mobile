import 'package:flutter/material.dart';

import '../../core/configs/constants/constants.dart';
import '../../core/shared/shared_methods.dart';
import '../../features/dashboard/presentation/widgets/bucket_header.dart';

class CustomCardWidget extends StatelessWidget {
  const CustomCardWidget({
    super.key,
    required this.title,
    required this.color,
    required this.children,
  });

  final String title;
  final Color color;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colors.cardSurface,
        border: Border.all(color: context.colors.borderColor, width: 0.7),
        borderRadius: BorderRadius.circular(10),
        boxShadow: cardBoxShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BucketHeader(
            title: title,
            bucketColor: color,
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              spacing: 15,
              children: children,
            ),
          ),
        ],
      ),
    );
  }
}
