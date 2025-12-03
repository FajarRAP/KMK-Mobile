import 'package:flutter/material.dart';

import '../../../../../../common/utils/map_color_util.dart';
import '../../../../../../core/configs/constants/constants.dart';
import '../../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../../dashboard/presentation/widgets/bucket_header.dart';
import '../../../../domain/entities/cost_budget_entity.dart';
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

  Color _mapHeaderColor(BuildContext context) {
    final colors = <Color>[];

    costBudgets.forEach((element) {
      final result = MapColorUtil.instance.mapColor(element.rate, threshold);
      colors.add(result);
    });

    final isAnyRed = colors.any((element) => element == context.colors.redKMK);
    final isAnyYellow = colors.any(
      (element) => element == context.colors.yellowKMK,
    );
    final isAnyGreen = colors.any(
      (element) => element == context.colors.greenKMK,
    );

    if (isAnyRed) {
      return context.colors.redKMK;
    } else if (isAnyYellow) {
      return context.colors.yellowKMK;
    } else if (isAnyGreen) {
      return context.colors.greenKMK;
    }

    return context.colors.greyKMK;
  }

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
            bucketColor: _mapHeaderColor(context),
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
