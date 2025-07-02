import 'package:flutter/material.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';

class DataResultWidget extends StatelessWidget {
  final EdgeInsetsGeometry padding;
  final String rate;
  final bool isInsideOrganizationCard;
  final Color colorBucket;
  final String result;
  final String total;

  const DataResultWidget({
    super.key,
    required this.padding,
    required this.rate,
    required this.isInsideOrganizationCard,
    required this.colorBucket,
    required this.result,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        spacing: isInsideOrganizationCard ? 5 : 35,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              rate,
              style: TextStyle(
                color: colorBucket,
                fontSize: 30,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.03,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: result,
                        style: TextStyle(
                          fontWeight: isInsideOrganizationCard
                              ? FontWeight.w500
                              : FontWeight.w400,
                          color: AppColors.blackColor,
                          fontSize: 16,
                          letterSpacing: -0.03,
                        ),
                      ),
                      TextSpan(
                        text: ' / $total',
                        style: const TextStyle(
                          fontWeight: FontWeight.w400,
                          color: AppColors.softGreyColor,
                          fontSize: 12,
                          letterSpacing: -0.03,
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  backgroundColor: AppColors.linearProgressBgColor,
                  minHeight: 14,
                  borderRadius: BorderRadius.circular(20),
                  value: 0.80,
                  valueColor: AlwaysStoppedAnimation<Color>(colorBucket),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
