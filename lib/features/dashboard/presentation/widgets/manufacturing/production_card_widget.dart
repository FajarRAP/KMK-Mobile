import 'package:flutter/material.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/dashboard/presentation/widgets/percentage_rate_widget.dart';
import 'package:kmk/features/manufacturing/production/presentation/pages/production_page.dart';

/// Any bucket where the majority of KPIs within the Yellow range, and no Red KPI exists.
class ProductionCardWidget extends StatelessWidget {
  const ProductionCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ProductionPage()),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: AppColors.borderColor, width: 0.7),
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, 4),
              color: AppColors.blackShadowColor.withValues(alpha: 0.07),
              blurRadius: 100,
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              height: 25,
              padding: const EdgeInsets.only(left: 12),
              decoration: const BoxDecoration(
                color: AppColors.activeThumbColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
              ),
              child: const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Production',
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
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          spacing: 3,
                          children: [
                            Text(
                              'Rate',
                              style: TextStyle(
                                color: AppColors.softGreyColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                letterSpacing: -0.02,
                              ),
                            ),
                            PercentageRateWidget(percentage: '1%'),
                          ],
                        ),
                        Text(
                          '97%',
                          style: TextStyle(
                            color: AppColors.yellowKMK,
                            fontSize: 42,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: '112.639',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.blackColor,
                                  fontSize: 14,
                                  letterSpacing: -0.02,
                                ),
                              ),
                              TextSpan(
                                text: ' / 115.648',
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.softGreyColor,
                                  fontSize: 14,
                                  letterSpacing: -0.02,
                                ),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 10),
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            LinearProgressIndicator(
                              backgroundColor: AppColors.linearProgressBgColor,
                              minHeight: 14,
                              borderRadius: BorderRadius.circular(20),
                              value: 0.95,
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                AppColors.activeThumbColor,
                              ),
                            ),
                            const Text(
                              "97.40%",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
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
