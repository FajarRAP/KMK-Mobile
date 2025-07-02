import 'package:flutter/material.dart';
import 'package:kmk/common/widgets/divider_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/dashboard/presentation/widgets/percentage_rate_widget.dart';
import 'package:kmk/features/manufacturing/assembly_setting_ratio/presentation/pages/assembly_setting_ratio_page.dart';

/// Bucket without any data found
class SettingRatioCardWidget extends StatelessWidget {
  const SettingRatioCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const AssemblySettingRatioPage(),
        ),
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
                  'Assembly Setting Ratio',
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
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: '0',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.blackColor,
                                  fontSize: 14,
                                  letterSpacing: -0.02,
                                ),
                              ),
                              TextSpan(
                                text: ' / 0',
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
                                AppColors.linearProgressBgColor,
                              ),
                            ),
                            const Text(
                              "0%",
                              style: TextStyle(
                                color: AppColors.blackKMK,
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
            const DividerWidget(),
            const SizedBox(height: 10),
            const Padding(
              padding: EdgeInsets.only(left: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 3,
                    children: [
                      Text(
                        'SPK Accuracy',
                        style: TextStyle(
                          color: AppColors.softGreyColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          letterSpacing: -0.02,
                        ),
                      ),
                      PercentageRateWidget(percentage: '36%'),
                    ],
                  ),
                  Text(
                    '93%',
                    style: TextStyle(
                      color: AppColors.yellowKMK,
                      fontSize: 36,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -2,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
