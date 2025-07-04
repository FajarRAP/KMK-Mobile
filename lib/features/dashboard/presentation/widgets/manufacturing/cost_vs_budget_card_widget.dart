import 'package:flutter/material.dart';
import 'package:kmk/common/widgets/divider_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/dashboard/presentation/widgets/percentage_rate_widget.dart';
import 'package:kmk/features/manufacturing/cost_vs_budget/presentation/pages/cost_vs_budget_page.dart';

/// Any bucket that contains at least one underperforming KPI.
class CostVsBudgetCardWidget extends StatelessWidget {
  const CostVsBudgetCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const CostVsBudgetPage()),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: AppColors.borderColor, width: 0.7),
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, 5),
              color: AppColors.greyShadow1Color.withValues(alpha: 0.2),
              blurRadius: 30,
            ),
            BoxShadow(
              color: AppColors.redShadowColor.withValues(alpha: 0.25),
              blurRadius: 20,
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              height: 25,
              padding: const EdgeInsets.only(left: 12),
              decoration: const BoxDecoration(
                color: AppColors.redKMK,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
              ),
              child: const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Cost vs Budget (\$/Pr)',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          spacing: 3,
                          children: [
                            Text(
                              'Labor',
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
                          '\$0.0020',
                          style: TextStyle(
                            color: AppColors.greenKMK,
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.02,
                          ),
                        ),
                        Text(
                          '/ \$0.0020',
                          style: TextStyle(
                            color: AppColors.softGreyColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            letterSpacing: -0.02,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    'On Budget',
                    style: TextStyle(
                      color: AppColors.greenKMK,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.02,
                    ),
                  ),
                ],
              ),
            ),
            const DividerWidget(),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          spacing: 3,
                          children: [
                            Text(
                              'Material',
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
                          '\$5.0060',
                          style: TextStyle(
                            color: AppColors.redKMK,
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.02,
                          ),
                        ),
                        Text(
                          '/ \$0.0020',
                          style: TextStyle(
                            color: AppColors.softGreyColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            letterSpacing: -0.02,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    'Over Budget',
                    style: TextStyle(
                      color: AppColors.redKMK,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.02,
                    ),
                  ),
                ],
              ),
            ),
            const DividerWidget(),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        spacing: 3,
                        children: [
                          Text(
                            'Overhead',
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
                        '\$10.8698',
                        style: TextStyle(
                          color: AppColors.greenKMK,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.02,
                        ),
                      ),
                      Text(
                        '/ \$0.0020',
                        style: TextStyle(
                          color: AppColors.softGreyColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          letterSpacing: -0.02,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    'On Budget',
                    style: TextStyle(
                      color: AppColors.greenKMK,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.02,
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
