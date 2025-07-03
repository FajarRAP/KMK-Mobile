import 'package:flutter/material.dart';
import 'package:kmk/common/widgets/app_bar_widget.dart';
import 'package:kmk/common/widgets/building_id_card_widget.dart';
import 'package:kmk/common/widgets/organization_id_card_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/core/domain/enums/metrics.dart';
import 'package:kmk/features/manufacturing/production/presentation/pages/production_detail_information.dart';

class ProductionPage extends StatelessWidget {
  const ProductionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Production',
          hasSwitch: false,
          hasBackButton: true,
          onBackButtonPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        children: [
          OrganizationIdCardWidget(
            organizationId: 'K1',
            metrics: Metrics.production,
            colorBucket: AppColors.redKMK,
            rate: '89.9%',
            result: '35,624',
            total: '39,608',
            buildings: List.generate(
              4,
              (index) => BuildingIdCardWidget(
                organizationId: 'K1',
                buildingId: 'D1',
                colorBucket: AppColors.yellowKMK,
                rate: '96.7%',
                result: '14,892',
                total: '15,408',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductionDetailInformation(
                      organizationId: 'K1',
                      buildingId: 'D1',
                      colorBucket: AppColors.greenKMK,
                    ),
                  ),
                ),
              ),
            ),

            // [
            // BuildingIdCardWidget(
            //   organizationId: 'K1',
            //   buildingId: 'D1',
            //   colorBucket: AppColors.yellowKMK,
            //   rate: '96.7%',
            //   result: '14,892',
            //   total: '15,408',
            // ),
            //   BuildingIdCardWidget(
            //     organizationId: 'K1',
            //     buildingId: 'D2',
            //     colorBucket: AppColors.redKMK,
            //     rate: '78%',
            //     result: '22,560',
            //     total: '22,560',
            //   ),
            //   BuildingIdCardWidget(
            //     organizationId: 'K1',
            //     buildingId: 'D3',
            //     colorBucket: AppColors.greenKMK,
            //     rate: '100%',
            //     result: '27,405',
            //     total: '26,280',
            //   ),
            // ],
          ),
          OrganizationIdCardWidget(
            organizationId: 'K6',
            metrics: Metrics.production,
            colorBucket: AppColors.greenKMK,
            rate: '101.3%',
            result: '77,015',
            total: '76,040',
            buildings: List.generate(
              4,
              (index) => BuildingIdCardWidget(
                organizationId: 'K6',
                buildingId: 'CVS',
                colorBucket: AppColors.yellowKMK,
                rate: '98.4%',
                result: '12,590',
                total: '12,800',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProductionDetailInformation(
                      organizationId: 'K6',
                      buildingId: 'CVS',
                      colorBucket: AppColors.greenKMK,
                    ),
                  ),
                ),
              ),
            ),
            // [
            // BuildingIdCardWidget(
            //   organizationId: 'K6',
            //   buildingId: 'CVS',
            //   colorBucket: AppColors.yellowKMK,
            //   rate: '98.4%',
            //   result: '12,590',
            //   total: '12,800',
            // ),
            //   BuildingIdCardWidget(
            //     organizationId: 'K6',
            //     buildingId: 'IM2',
            //     colorBucket: AppColors.greenKMK,
            //     rate: '100%',
            //     result: '22,560',
            //     total: '22,560',
            //   ),
            //   BuildingIdCardWidget(
            //     organizationId: 'K6',
            //     buildingId: 'QM2',
            //     colorBucket: AppColors.greenKMK,
            //     rate: '104.3%',
            //     result: '27,405',
            //     total: '26,280',
            //   ),
            //   BuildingIdCardWidget(
            //     organizationId: 'K6',
            //     buildingId: 'XM2',
            //     colorBucket: AppColors.greenKMK,
            //     rate: '100.4%',
            //     result: '14,460',
            //     total: '14,400',
            //   ),
            // ],
          ),
          Container(
            height: 44,
            margin: const EdgeInsets.only(top: 10),
            color: Colors.white,
            child: const Center(
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'INFORMATION | ',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.softGreyColor,
                        fontSize: 10,
                        letterSpacing: -0.02,
                      ),
                    ),
                    TextSpan(
                      text:
                          'Finishing production result by building or factory',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: AppColors.softGreyColor,
                        fontSize: 10,
                        letterSpacing: -0.02,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
