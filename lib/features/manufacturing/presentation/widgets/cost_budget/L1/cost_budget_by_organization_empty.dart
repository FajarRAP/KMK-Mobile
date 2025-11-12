import 'package:flutter/material.dart';

import '../../../../../../core/configs/constants/constants.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../../dashboard/presentation/widgets/bucket_header.dart';
import 'cost_budget_by_organization_item_empty.dart';

class CostBudgetByOrganizationEmpty extends StatelessWidget {
  const CostBudgetByOrganizationEmpty({
    super.key,
    required this.organizationId,
  });

  final String organizationId;

  @override
  Widget build(BuildContext context) {
    const costBudgets = ['labor', 'material', 'overhead'];

    return Container(
      decoration: context.cardDecoration.copyWith(
        borderRadius: BorderRadius.circular(8),
        boxShadow: BoxShadows.cardBoxShadow50,
      ),
      child: Column(
        children: [
          BucketHeader(title: organizationId),
          ListView.separated(
            itemBuilder: (context, index) => CostBudgetByOrganizationItemEmpty(
              organizationId: organizationId,
              type: costBudgets[index],
            ),
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemCount: costBudgets.length,
            padding: const EdgeInsets.all(10),
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
          ),
        ],
      ),
    );
  }
}
