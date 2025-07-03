import 'package:flutter/material.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/core/domain/enums/metrics.dart';

class DataResultWidget extends StatelessWidget {
  final EdgeInsetsGeometry padding;
  final bool isInsideOrganizationCard;
  final Color? colorBucket;
  final String? rate;
  final String? result;
  final String? total;
  final Metrics metrics;

  const DataResultWidget({
    super.key,
    required this.padding,
    required this.isInsideOrganizationCard,
    this.colorBucket,
    this.rate,
    this.result,
    this.total,
    this.metrics = Metrics.production,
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
            child: switch (metrics) {
              Metrics.costVsBudget => Text(
                rate ?? 'N/A',
                style: TextStyle(
                  color: rate == null && !isInsideOrganizationCard
                      ? AppColors.blackKMK
                      : colorBucket,
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.03,
                ),
                textAlign: rate == null && !isInsideOrganizationCard
                    ? TextAlign.center
                    : null,
              ),
              _ => Text(
                rate == null && isInsideOrganizationCard
                    ? ''
                    : rate == null && !isInsideOrganizationCard
                    ? '-'
                    : rate ?? '',
                style: TextStyle(
                  color: rate == null && !isInsideOrganizationCard
                      ? AppColors.blackKMK
                      : colorBucket,
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.03,
                ),
                textAlign: rate == null && !isInsideOrganizationCard
                    ? TextAlign.center
                    : null,
              ),
            },
          ),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    children: switch (metrics) {
                      Metrics.costVsBudget => [
                        TextSpan(
                          text: result != null ? '\$$result' : '0',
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
                          text: total != null ? ' / \$$total' : ' / 0',
                          style: const TextStyle(
                            fontWeight: FontWeight.w400,
                            color: AppColors.softGreyColor,
                            fontSize: 12,
                            letterSpacing: -0.03,
                          ),
                        ),
                      ],
                      _ => [
                        TextSpan(
                          text: result != null ? '$result' : '0',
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
                          text: total != null ? ' / $total' : ' / 0',
                          style: const TextStyle(
                            fontWeight: FontWeight.w400,
                            color: AppColors.softGreyColor,
                            fontSize: 12,
                            letterSpacing: -0.03,
                          ),
                        ),
                      ],
                    },
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  backgroundColor: AppColors.linearProgressBgColor,
                  minHeight: 14,
                  borderRadius: BorderRadius.circular(20),
                  value: rate != null ? 0.80 : 0,
                  valueColor: rate != null || colorBucket != null
                      ? AlwaysStoppedAnimation<Color>(colorBucket!)
                      : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
