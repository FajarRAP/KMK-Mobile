import 'package:flutter/material.dart';
import 'package:kmk/common/widgets/app_bar_widget.dart';
import 'package:kmk/common/widgets/building_id_card_widget.dart';
import 'package:kmk/common/widgets/organization_id_card_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/core/domain/enums/metrics.dart';
import 'package:kmk/features/manufacturing/assembly_setting_ratio/presentation/pages/assembly_setting_ratio_detail_information_page.dart';

class AssemblySettingRatioPage extends StatelessWidget {
  const AssemblySettingRatioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Assembly Setting Ratio',
          hasSwitch: false,
          hasBackButton: true,
          onBackButtonPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 10),
        children: [
          OrganizationIdCardWidget(
            organizationId: 'K1',
            metrics: Metrics.assemblySettingRatio,
            colorBucket: AppColors.greyKMK,
            rate: null,
            result: null,
            total: null,
            buildings: List.generate(
              6,
              (index) => BuildingIdCardWidget(
                organizationId: 'K1',
                buildingId: 'D1',
                colorBucket: AppColors.greyKMK,
                rate: null,
                result: null,
                total: null,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const AssemblySettingRatioDetailInformationPage(
                          organizationId: 'K1',
                          buildingId: 'D1',
                          colorBucket: AppColors.greyKMK,
                        ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
