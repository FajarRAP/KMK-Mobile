import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/custom_card_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/configs/theme/app_colors.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../widgets/detail_widget.dart';

class AccidentsDetailInformationPage extends StatelessWidget {
  const AccidentsDetailInformationPage({
    super.key,
    required this.organizationId,
    required this.location,
  });

  final String organizationId;
  final String location;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Detail Information',
          hasSwitch: false,
          hasBackButton: true,
          onBackButtonPressed: context.pop,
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
                      '$organizationId - ${location.toTitleCase} - Accidents',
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
