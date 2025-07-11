import 'package:flutter/material.dart';
import 'package:kmk/common/widgets/app_bar_widget.dart';
import 'package:kmk/common/widgets/footer_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/customer_promise/costing_mi_score/presentation/widgets/category_item_widget.dart';

class CostingMiScorePage extends StatelessWidget {
  final categories = [
    {'type': 'Labor Mins Improvement', 'rate': '92%', 'color': 'yellow'},
    {'type': 'DN/CN AMT', 'rate': '74%', 'color': 'red'},
    {'type': 'Quote Timeliness (Pre Conf)', 'rate': '92%', 'color': 'yellow'},
    {'type': 'Modernization Value Capture', 'rate': '86%', 'color': 'red'},
    {'type': 'CBD Accuracy Audit', 'rate': '79%', 'color': 'red'},
    {'type': 'Rework Reduction', 'rate': '68%', 'color': 'red'},
    {'type': 'BOL Placeholder Comments', 'rate': '91%', 'color': 'yellow'},
    {'type': 'Weighted Submission Quality', 'rate': '92%', 'color': 'yellow'},
  ];

  CostingMiScorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Costing MI Score',
          hasSwitch: false,
          hasBackButton: true,
          onBackButtonPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.all(10),
                    padding: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(
                        color: AppColors.borderColor,
                        width: 0.7,
                      ),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          offset: const Offset(0, 4),
                          color: Colors.black.withValues(alpha: 0.07),
                          blurRadius: 50,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Container(
                          height: 35,
                          padding: const EdgeInsets.only(left: 12),
                          decoration: const BoxDecoration(
                            color: AppColors.redKMK,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(8),
                              topRight: Radius.circular(8),
                            ),
                          ),
                          child: const Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Costing',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            final category = categories[index];
                            return CategoryItemWidget(
                              title: category['type']!,
                              rate: category['rate']!,
                              colorBucket: switch (category['color']) {
                                'yellow' => AppColors.yellowKMK,
                                'red' => AppColors.redKMK,
                                _ => AppColors.greyKMK,
                              },
                            );
                          },
                          itemCount: categories.length,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const FooterWidget(text: '-'),
        ],
      ),
    );
  }
}
