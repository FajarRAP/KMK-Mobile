import 'package:flutter/material.dart';

import '../../core/configs/constants/constants.dart';
import '../../core/shared/shared_methods.dart';
import '../../features/dashboard/presentation/widgets/bucket_header.dart';

class CustomCardWidget extends StatelessWidget {
  const CustomCardWidget({
    super.key,
    required this.title,
    required this.color,
    this.isDetailCard = false,
    required this.children,
  });

  final String title;
  final Color color;
  final bool isDetailCard;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colors.cardSurface,
        border: Border.all(color: context.colors.borderColor, width: 0.7),
        borderRadius: BorderRadius.circular(10),
        boxShadow: BoxShadows.cardBoxShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          !isDetailCard
              ? BucketHeader(
                  title: title,
                  bucketColor: color,
                )
              : Container(
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: context.colors.borderColor,
                      width: 0.7,
                    ),
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(8),
                    ),
                    color: context.colors.cardColor,
                  ),
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      color: context.colors.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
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
