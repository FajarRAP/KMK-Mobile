import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: context.colors.borderColor,
          width: 0.7,
        ),
        color: context.colors.cardSurface,
      ),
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
                fontSize: 14.sp,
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
                fontSize: 14.sp,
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
