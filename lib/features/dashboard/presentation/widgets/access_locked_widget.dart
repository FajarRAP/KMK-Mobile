import 'package:flutter/material.dart';

import '../../../../core/shared/shared_methods.dart';

class AccessLockedWidget extends StatelessWidget {
  const AccessLockedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        alignment: Alignment.topRight,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: context.colors.accessLockedColor.withValues(alpha: 0.7),
        ),
        padding: const EdgeInsets.only(right: 12, top: 8),
        child: const Icon(
          Icons.lock_outline_rounded,
          color: Colors.white,
          size: 18,
        ),
      ),
    );
  }
}
