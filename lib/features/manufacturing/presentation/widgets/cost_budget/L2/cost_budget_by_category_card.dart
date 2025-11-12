import 'package:flutter/material.dart';

import '../../../../../../core/configs/constants/constants.dart';
import '../../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../../dashboard/presentation/widgets/bucket_header.dart';
import '../../../../domain/entities/cost_budget_entity.dart';
import '../../../utils/cost_budget_util.dart';
import 'cost_budget_by_category_card_item.dart';

class CostBudgetByCategoryCard extends StatelessWidget {
  const CostBudgetByCategoryCard({
    super.key,
    required this.organizationId,
    required this.category,
    required this.costBudgets,
    required this.threshold,
  });

  final String organizationId;
  final String category;
  final List<CostBudgetEntity> costBudgets;
  final ThresholdEntity threshold;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: context.cardDecoration.copyWith(
        borderRadius: BorderRadius.circular(8),
        boxShadow: BoxShadows.cardBoxShadow50,
      ),
      child: Column(
        children: [
          BucketHeader(
            title: '$organizationId - ${category.toTitleCase}',
            bucketColor: CostBudgetUtil.determineBucketColor(
              context,
              costBudgets,
              threshold,
            ),
          ),
          ListView.separated(
            itemBuilder: (context, index) => CostBudgetByCategoryCardItem(
              costBudget: costBudgets[index],
              threshold: threshold,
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
