import 'package:flutter/material.dart';
import 'package:kmk/common/widgets/app_bar_widget.dart';
import 'package:kmk/common/widgets/footer_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/health_and_safety/accidents/presentation/widgets/custom_card_widget.dart';
import 'package:kmk/features/health_and_safety/accidents/presentation/widgets/severity_status_widget.dart';
import 'package:kmk/features/health_and_safety/accidents/presentation/widgets/severity_table_widget.dart';

class AccidentsPage extends StatelessWidget {
  const AccidentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Accidents',
          hasSwitch: false,
          hasBackButton: true,
          onBackButtonPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
              children: const [
                CustomCardWidget(
                  title: 'K1',
                  color: AppColors.greenKMK,
                  children: [
                    SeverityStatusWidget(medium: 22, serious: 0, fatality: 1),
                    SeverityTableWidget(
                      organizationId: 'K1',
                      details: [
                        {
                          "location": "MAIN OFFICE",
                          "medium": 1,
                          "serious": 1,
                          "fatality": 0,
                        },
                        {
                          "location": "MAIN OFFICE",
                          "medium": 1,
                          "serious": 1,
                          "fatality": 0,
                        },
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 20),
                CustomCardWidget(
                  title: 'K6',
                  color: AppColors.redKMK,
                  children: [
                    SeverityStatusWidget(medium: 22, serious: 0, fatality: 1),
                    SeverityTableWidget(
                      organizationId: 'K6',
                      details: [
                        {
                          "location": "MAIN OFFICE",
                          "medium": 1,
                          "serious": 1,
                          "fatality": 0,
                        },
                        {
                          "location": "MAIN OFFICE",
                          "medium": 1,
                          "serious": 1,
                          "fatality": 0,
                        },
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          const FooterWidget(text: '-'),
        ],
      ),
    );
  }
}
