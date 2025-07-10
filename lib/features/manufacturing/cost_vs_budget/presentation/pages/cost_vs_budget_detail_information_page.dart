import 'package:flutter/material.dart';
import 'package:kmk/common/widgets/app_bar_widget.dart';
import 'package:kmk/common/widgets/footer_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/manufacturing/cost_vs_budget/presentation/widgets/detail_item_widget.dart';
import 'package:kmk/features/manufacturing/cost_vs_budget/presentation/widgets/item_not_found_widget.dart';

class CostVsBudgetDetailInformationPage extends StatelessWidget {
  final String organizationId;
  final String costingCategory;
  final Color colorBucket;
  final String? buildingIdRate;
  final List<String> categories;

  const CostVsBudgetDetailInformationPage({
    super.key,
    required this.organizationId,
    required this.costingCategory,
    required this.colorBucket,
    required this.buildingIdRate,
    required this.categories,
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
              children: [
                Container(
                  margin: const EdgeInsets.fromLTRB(10, 20, 10, 20),
                  padding: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                      color: AppColors.borderColor,
                      width: 0.7,
                    ),
                    borderRadius: BorderRadius.circular(8),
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
                        decoration: BoxDecoration(
                          color: colorBucket,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(8),
                            topRight: Radius.circular(8),
                          ),
                        ),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            '$organizationId - $costingCategory',
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      buildingIdRate != null
                          ? ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                final category = categories[index];

                                return DetailItemWidget(
                                  organizationId: organizationId,
                                  costingCategory: costingCategory,
                                  colorBucket: colorBucket,
                                  category: category,
                                );
                              },
                              itemCount: categories.length,
                            )
                          : ItemNotFoundWidget(
                              organizationId: organizationId,
                              buildingId: costingCategory,
                            ),
                    ],
                  ),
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
