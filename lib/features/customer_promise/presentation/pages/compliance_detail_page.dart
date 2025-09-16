import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../widgets/compliance_card_item.dart';

class ComplianceDetailPage extends StatefulWidget {
  const ComplianceDetailPage({super.key});

  @override
  State<ComplianceDetailPage> createState() => _ComplianceDetailPageState();
}

class _ComplianceDetailPageState extends State<ComplianceDetailPage> {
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
                      'K1 - Compliance',
                      style: TextStyle(
                        color: AppColors.blackKMK,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Divider(height: 1, color: AppColors.borderColor),
                  const SizedBox(height: 15),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.borderColor),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: cardBoxShadow,
                      color: Colors.white,
                    ),
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    padding: const EdgeInsets.all(10),
                    child: ListView.separated(
                      itemBuilder: (context, index) => Row(
                        children: [
                          Expanded(
                            child: ComplianceCardItem(
                              achivement: 'Certified',
                              name: 'ISOLOREM',
                              status: 'Target Met',
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: ComplianceCardItem(
                              achivement: 'Certified',
                              name: 'ISOLOREM',
                              status: 'Target Met',
                            ),
                          ),
                        ],
                      ),
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 15),
                      itemCount: 4,
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                    ),
                  ),
                  const SizedBox(height: 15),
                ],
              ),
            ),
          ),
          const SliverFillRemaining(
            hasScrollBody: false,
            child: FooterWidget(
              text: 'KPI Master Plan Footer Information',
            ),
          )
        ],
      ),
    );
  }
}
