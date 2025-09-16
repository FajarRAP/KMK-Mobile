import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/shared/shared_methods.dart';
import '../widgets/cosma_card_item.dart';

class CosmaDetailPage extends StatefulWidget {
  const CosmaDetailPage({super.key});

  @override
  State<CosmaDetailPage> createState() => _CosmaDetailPageState();
}

class _CosmaDetailPageState extends State<CosmaDetailPage> {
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
                      'K1 - COSMA',
                      style: TextStyle(
                        color: AppColors.blackKMK,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Divider(height: 1, color: AppColors.borderColor),
                  const SizedBox(height: 15),
                  ListView.separated(
                    itemBuilder: (context, index) => CosmaCardItem(
                      name: 'Lorem ' * 5,
                      rate: '20000'.toThousandSeparator,
                      plan: '10000'.toThousandSeparator,
                      result: '100%',
                    ),
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemCount: 5,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                  ),
                  const SizedBox(height: 15),
                ],
              ),
            ),
          ),
          const SliverFillRemaining(
            hasScrollBody: false,
            child: FooterWidget(text: 'KPI Master Plan Footer Information'),
          ),
        ],
      ),
    );
  }
}
