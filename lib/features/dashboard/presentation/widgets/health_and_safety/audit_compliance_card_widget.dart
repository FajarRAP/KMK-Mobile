import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:kmk/common/widgets/divider_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/dashboard/presentation/widgets/percentage_rate_widget.dart';
import 'package:kmk/features/health_and_safety/audit_compliance/presentation/pages/audit_compliance_page.dart';

/// Bucket without any data found
class AuditComplianceCardWidget extends StatelessWidget {
  const AuditComplianceCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const AuditCompliancePage()),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: AppColors.borderColor, width: 0.8),
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, 5),
              color: AppColors.greyShadow1Color.withValues(alpha: 0.2),
              blurRadius: 30,
            ),
            BoxShadow(
              color: AppColors.greyShadow2Color.withValues(alpha: 0.25),
              blurRadius: 20,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 25,
              padding: const EdgeInsets.only(left: 12),
              decoration: const BoxDecoration(
                color: AppColors.greyKMK,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
              ),
              child: const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Audit Compliance',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        spacing: 3,
                        children: [
                          Text(
                            'Audit Comply',
                            style: TextStyle(
                              color: AppColors.softGreyColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              letterSpacing: -0.02,
                            ),
                          ),
                          PercentageRateWidget(percentage: '0'),
                        ],
                      ),
                      Text(
                        '0%',
                        style: TextStyle(
                          color: AppColors.blackKMK,
                          fontSize: 42,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -2,
                        ),
                      ),
                    ],
                  ),
                  RatingBar.builder(
                    itemCount: 5,
                    itemSize: 30,
                    unratedColor: AppColors.linearProgressBgColor,
                    itemBuilder: (context, index) =>
                        const Icon(Icons.star_rounded, color: Colors.amber),
                    onRatingUpdate: (value) {},
                  ),
                ],
              ),
            ),
            const DividerWidget(),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    spacing: 3,
                    children: [
                      Text(
                        'Overtime Cost',
                        style: TextStyle(
                          color: AppColors.softGreyColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          letterSpacing: -0.02,
                        ),
                      ),
                      PercentageRateWidget(percentage: '0'),
                    ],
                  ),
                  Text(
                    '0%',
                    style: TextStyle(
                      color: AppColors.blackKMK,
                      fontSize: 42,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -2,
                    ),
                  ),
                ],
              ),
            ),
            const DividerWidget(),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    spacing: 3,
                    children: [
                      Text(
                        'Major Findings',
                        style: TextStyle(
                          color: AppColors.softGreyColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          letterSpacing: -0.02,
                        ),
                      ),
                      PercentageRateWidget(percentage: '0'),
                    ],
                  ),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '0',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.blackKMK,
                            fontSize: 36,
                            letterSpacing: -0.03,
                          ),
                        ),
                        TextSpan(
                          text: ' / 0',
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            color: AppColors.softGreyColor,
                            fontSize: 18,
                            letterSpacing: -0.04,
                          ),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
