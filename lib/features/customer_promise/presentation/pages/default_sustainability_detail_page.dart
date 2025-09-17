import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../widgets/sustainability_detail_table.dart';

class DefaultSustainabilityDetailPage extends StatefulWidget {
  const DefaultSustainabilityDetailPage({super.key});

  @override
  State<DefaultSustainabilityDetailPage> createState() =>
      _DefaultSustainabilityDetailPageState();
}

class _DefaultSustainabilityDetailPageState
    extends State<DefaultSustainabilityDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          onBackButtonPressed: context.pop,
          hasBackButton: true,
          hasSwitch: false,
          title: 'Detail Information',
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.borderColor),
                color: Colors.white,
              ),
              margin: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 20,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    child: Text(
                      'K1 - Default Sustainability Detail',
                      style: TextStyle(
                        color: AppColors.blackKMK,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Divider(height: 1, color: AppColors.borderColor),
                  const SizedBox(height: 15),
                  Container(
                    clipBehavior: Clip.antiAliasWithSaveLayer,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: cardBoxShadow,
                    ),
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    child: const SustainabilityDetailTable(),
                  ),
                  const SizedBox(height: 15),
                ],
              ),
            ),
          ),
          const SliverFillRemaining(
            hasScrollBody: false,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: FooterWidget(
                text: 'KPI Master Plan Footer Information',
              ),
            ),
          )
        ],
      ),
    );
  }
}
