import 'package:flutter/material.dart';
import 'package:kmk/common/widgets/app_bar_widget.dart';
import 'package:kmk/common/widgets/building_id_card_widget.dart';
import 'package:kmk/common/widgets/footer_widget.dart';
import 'package:kmk/common/widgets/organization_id_card_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/core/domain/enums/metrics.dart';

class FirstTimeThroughPage extends StatelessWidget {
  const FirstTimeThroughPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'First Time Through',
          hasSwitch: false,
          hasBackButton: true,
          onBackButtonPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        children: [
          OrganizationIdCardWidget(
            organizationId: 'K1',
            colorBucket: AppColors.yellowKMK,
            rate: '93.5%',
            result: '93,726',
            total: '100,261',
            buildings: [
              BuildingIdCardWidget(
                organizationId: 'K1',
                buildingId: 'FG Rework',
                rate: '98.5%',
                colorBucket: AppColors.yellowKMK,
                result: '6,552',
                total: '6,650',
                onTap: () {},
              ),
              BuildingIdCardWidget(
                organizationId: 'K1',
                buildingId: 'FG B-Grade',
                rate: '1.1%',
                colorBucket: AppColors.redKMK,
                result: '73',
                total: '6,650',
                onTap: () {},
              ),
              BuildingIdCardWidget(
                organizationId: 'K1',
                buildingId: 'FG C-Grade',
                rate: '0.4%',
                colorBucket: AppColors.redKMK,
                result: '25',
                total: '6,650',
                onTap: () {},
              ),
              BuildingIdCardWidget(
                organizationId: 'K1',
                buildingId: 'Bottom Rework',
                rate: '31.4%',
                colorBucket: AppColors.redKMK,
                result: '747',
                total: '2,378.5',
                onTap: () {},
              ),
              BuildingIdCardWidget(
                organizationId: 'K1',
                buildingId: 'Bottom C-Grade',
                rate: '68.6%',
                colorBucket: AppColors.redKMK,
                result: '1,631.5',
                total: '2,378.5',
                onTap: () {},
              ),
              BuildingIdCardWidget(
                organizationId: 'K1',
                buildingId: 'Sewing Rework',
                colorBucket: AppColors.redKMK,
                rate: null,
                onTap: () {},
              ),
            ],
            metrics: Metrics.firstTimeThrough,
          ),
          OrganizationIdCardWidget(
            organizationId: 'K6',
            colorBucket: AppColors.yellowKMK,
            rate: '93.5%',
            result: '93,726',
            total: '100,261',
            buildings: [
              BuildingIdCardWidget(
                organizationId: 'K1',
                buildingId: 'FG Rework',
                rate: '98.5%',
                colorBucket: AppColors.yellowKMK,
                onTap: () {},
              ),
              BuildingIdCardWidget(
                organizationId: 'K1',
                buildingId: 'FG B-Grade',
                rate: '1.1%',
                colorBucket: AppColors.redKMK,
                result: '73',
                total: '6,650',
                onTap: () {},
              ),
              BuildingIdCardWidget(
                organizationId: 'K1',
                buildingId: 'FG C-Grade',
                rate: '0.4%',
                colorBucket: AppColors.redKMK,
                result: '25',
                total: '6,650',
                onTap: () {},
              ),
              BuildingIdCardWidget(
                organizationId: 'K1',
                buildingId: 'Bottom Rework',
                rate: '31.4%',
                colorBucket: AppColors.redKMK,
                result: '747',
                total: '2,378.5',
                onTap: () {},
              ),
              BuildingIdCardWidget(
                organizationId: 'K1',
                buildingId: 'Bottom C-Grade',
                rate: '68.6%',
                colorBucket: AppColors.redKMK,
                result: '1,631.5',
                total: '2,378.5',
                onTap: () {},
              ),
              BuildingIdCardWidget(
                organizationId: 'K1',
                buildingId: 'Sewing Rework',
                colorBucket: AppColors.redKMK,
                rate: null,
                onTap: () {},
              ),
            ],
            metrics: Metrics.firstTimeThrough,
          ),
          const FooterWidget(
            text: 'Finishing production result by building or factory',
          ),
        ],
      ),
    );
  }
}
