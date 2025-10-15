import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/shared/shared_methods.dart';

import '../../core/shared/shared_methods.dart';

class FooterWidget extends StatelessWidget {
  const FooterWidget({
    super.key,
    required this.text,
  });
  
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44.h,
      color: context.colors.titleColor,
      child: Center(
        child: Text.rich(
          TextSpan(
            children: [
               TextSpan(
                text: 'INFORMATION | ',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: context.colors.softGreyColor,
                  fontSize: 10,
                  letterSpacing: -0.02,
                ),
              ),
              TextSpan(
                text: text,
                style:  TextStyle(
                  fontWeight: FontWeight.w400,
                  color: context.colors.softGreyColor,
                  fontSize: 10,
                  letterSpacing: -0.02,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
