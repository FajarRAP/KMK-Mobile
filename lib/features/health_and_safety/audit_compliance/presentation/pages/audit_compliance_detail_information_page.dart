import 'package:flutter/material.dart';
import 'package:kmk/common/widgets/app_bar_widget.dart';
import 'package:kmk/common/widgets/custom_card_widget.dart';
import 'package:kmk/common/widgets/footer_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/health_and_safety/audit_compliance/presentation/widgets/detail_information_widget.dart';

class AuditComplianceDetailInformationPage extends StatelessWidget {
  const AuditComplianceDetailInformationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Detail Information',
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
                  title: 'K6 - Major Findings',
                  color: AppColors.redKMK,
                  children: [
                    DetailInformationWidget(),
                    // SizedBox(height: 15),
                    DetailInformationWidget(),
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
