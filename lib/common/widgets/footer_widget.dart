import 'package:flutter/material.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';

class FooterWidget extends StatelessWidget {
  const FooterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      margin: const EdgeInsets.only(top: 10),
      color: Colors.white,
      child: const Center(
        child: Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'INFORMATION | ',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.softGreyColor,
                  fontSize: 10,
                  letterSpacing: -0.02,
                ),
              ),
              TextSpan(
                text: 'Finishing production result by building or factory',
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  color: AppColors.softGreyColor,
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
