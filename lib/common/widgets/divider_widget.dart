import 'package:flutter/material.dart';

import '../../core/shared/shared_methods.dart';

class DividerWidget extends StatelessWidget {
  const DividerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 0.8,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            context.colors.primaryDividerColor,
            context.colors.secondaryDividerColor,
            context.colors.tertiaryDividerColor,
          ],
        ),
      ),
    );
  }
}
