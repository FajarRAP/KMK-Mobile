import 'package:flutter/material.dart';
import 'package:kmk/common/widgets/app_bar_widget.dart';
import 'package:kmk/common/widgets/building_id_card_widget.dart';
import 'package:kmk/common/widgets/footer_widget.dart';
import 'package:kmk/common/widgets/organization_id_card_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/manufacturing/cost_vs_budget/presentation/pages/cost_vs_budget_detail_information_page.dart';

import '../../../../../core/enums/enums.dart';

class CostVsBudgetPage extends StatelessWidget {
  const CostVsBudgetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Cost vs Budget',
          hasSwitch: false,
          hasBackButton: true,
          onBackButtonPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        children: [
          // K1
          OrganizationIdCardWidget(
            organization: 'K1',
            metrics: Metrics.costVsBudget,
            colorBucket: AppColors.greyKMK,
            buildings: [
              BuildingIdCardWidget(
                // organizationId: 'K1',
                buildingId: 'Labor',
                metrics: Metrics.costVsBudget,
                rate: null,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const CostVsBudgetDetailInformationPage(
                          organizationId: 'K1',
                          costingCategory: 'Labor',
                          colorBucket: AppColors.greyKMK,
                          buildingIdRate: null,
                          categories: [],
                        ),
                  ),
                ),
              ),
              BuildingIdCardWidget(
                // organizationId: 'K1',
                buildingId: 'Material',
                metrics: Metrics.costVsBudget,
                rate: null,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const CostVsBudgetDetailInformationPage(
                          organizationId: 'K1',
                          costingCategory: 'Material',
                          colorBucket: AppColors.greyKMK,
                          buildingIdRate: null,
                          categories: [],
                        ),
                  ),
                ),
              ),
              BuildingIdCardWidget(
                // organizationId: 'K1',
                buildingId: 'Overhead',
                metrics: Metrics.costVsBudget,
                rate: null,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const CostVsBudgetDetailInformationPage(
                          organizationId: 'K1',
                          costingCategory: 'Overhead',
                          colorBucket: AppColors.greyKMK,
                          buildingIdRate: null,
                          categories: [],
                        ),
                  ),
                ),
              ),
            ],
          ),
          // K6
          OrganizationIdCardWidget(
            organization: 'K6',
            metrics: Metrics.costVsBudget,
            colorBucket: AppColors.greyKMK,
            buildings: [
              BuildingIdCardWidget(
                // organizationId: 'K6',
                buildingId: 'Labor',
                metrics: Metrics.costVsBudget,
                rate: '100%',
                colorBucket: AppColors.greenKMK,
                result: '1',
                total: '1',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const CostVsBudgetDetailInformationPage(
                          organizationId: 'K6',
                          costingCategory: 'Labor',
                          colorBucket: AppColors.greyKMK,
                          buildingIdRate: '100%',
                          categories: ['Labor'],
                        ),
                  ),
                ),
              ),
              BuildingIdCardWidget(
                // organizationId: 'K6',
                buildingId: 'Material',
                metrics: Metrics.costVsBudget,
                rate: '100%',
                colorBucket: AppColors.greenKMK,
                result: '1',
                total: '1',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const CostVsBudgetDetailInformationPage(
                          organizationId: 'K6',
                          costingCategory: 'Material',
                          colorBucket: AppColors.greyKMK,
                          buildingIdRate: '100%',
                          categories: [
                            'Additional material (upper + bottom)',
                            'Chemical Loss',
                            'EMC Reduce',
                            'Excess material',
                            'AAA',
                          ],
                        ),
                  ),
                ),
              ),
              BuildingIdCardWidget(
                // organizationId: 'K6',
                buildingId: 'Overhead',
                metrics: Metrics.costVsBudget,
                rate: null,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const CostVsBudgetDetailInformationPage(
                          organizationId: 'K6',
                          costingCategory: 'Overhead',
                          colorBucket: AppColors.greyKMK,
                          buildingIdRate: null,
                          categories: [],
                        ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const FooterWidget(text: '-'),
        ],
      ),
    );
  }
}
