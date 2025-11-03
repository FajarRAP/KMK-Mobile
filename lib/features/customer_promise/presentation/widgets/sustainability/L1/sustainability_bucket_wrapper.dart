import 'package:flutter/material.dart';

import '../../../../../../core/shared/shared_methods.dart';

class SustainabilityBucketWrapper extends StatelessWidget {
  const SustainabilityBucketWrapper({
    super.key,
    required this.children,
  });

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colors.cardSurfaceSoft,
        border: Border.all(color: context.colors.borderColor),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 5,
        vertical: 10,
      ),
      child: Column(
        spacing: 10,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }
}
