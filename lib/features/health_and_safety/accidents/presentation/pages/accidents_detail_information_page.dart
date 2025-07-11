import 'package:flutter/material.dart';
import 'package:kmk/common/utils/converter_util.dart';
import 'package:kmk/common/widgets/app_bar_widget.dart';
import 'package:kmk/common/widgets/footer_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/health_and_safety/accidents/presentation/widgets/custom_card_widget.dart';
import 'package:kmk/features/health_and_safety/accidents/presentation/widgets/detail_widget.dart';

class AccidentsDetailInformationPage extends StatelessWidget {
  final String organizationId;
  final String location;

  const AccidentsDetailInformationPage({
    super.key,
    required this.organizationId,
    required this.location,
  });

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
              children: [
                CustomCardWidget(
                  title:
                      '$organizationId - ${ConverterUtil.toTitleCase(location)} - Accidents',
                  color: AppColors.redKMK,
                  children: const [DetailWidget()],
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
