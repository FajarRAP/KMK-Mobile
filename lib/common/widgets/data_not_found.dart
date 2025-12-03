import 'package:flutter/material.dart';

import '../../core/shared/shared_methods.dart';

class DataNotFound extends StatelessWidget {
  const DataNotFound({
    super.key,
    required this.title,
    required this.message,
  });

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: context.cardDecoration.copyWith(boxShadow: []),
      margin: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 4,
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
          Divider(
            height: 1,
            color: context.colors.borderColor,
            thickness: 0.7,
          ),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Text(
              message,
              style: TextStyle(
                fontSize: 14,
                color: context.colors.onSurface,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
