import 'package:flutter/material.dart';
import 'package:kmk/common/widgets/app_bar_widget.dart';
import 'package:kmk/common/widgets/building_id_card_widget.dart';
import 'package:kmk/common/widgets/organization_id_card_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/core/domain/enums/metrics.dart';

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
        children: const [
          OrganizationIdCardWidget(
            organizationId: 'K1',
            metrics: Metrics.costVsBudget,
            colorBucket: AppColors.greyKMK,
            buildings: [
              BuildingIdCardWidget(
                organizationId: 'K1',
                buildingId: 'Labor',
                metrics: Metrics.costVsBudget,
                rate: null,
              ),
              BuildingIdCardWidget(
                organizationId: 'K1',
                buildingId: 'Material',
                metrics: Metrics.costVsBudget,
              ),
              BuildingIdCardWidget(
                organizationId: 'K1',
                buildingId: 'Overhead',
                metrics: Metrics.costVsBudget,
              ),
            ],
          ),
          OrganizationIdCardWidget(
            organizationId: 'K6',
            metrics: Metrics.costVsBudget,
            colorBucket: AppColors.greyKMK,
            buildings: [
              BuildingIdCardWidget(
                organizationId: 'K1',
                buildingId: 'Labor',
                metrics: Metrics.costVsBudget,
                rate: '100%',
                colorBucket: AppColors.greenKMK,
                result: '1',
                total: '1',
              ),
              BuildingIdCardWidget(
                organizationId: 'K1',
                buildingId: 'Material',
                metrics: Metrics.costVsBudget,
                rate: '100%',
                colorBucket: AppColors.greenKMK,
                result: '1',
                total: '1',
              ),
              BuildingIdCardWidget(
                organizationId: 'K1',
                buildingId: 'Overhead',
                metrics: Metrics.costVsBudget,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
