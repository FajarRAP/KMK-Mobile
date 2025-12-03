import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/cost_budget_entity.dart';
import '../utils/cost_budget_util.dart';
import 'cost_budget_by_organization_item_widget.dart';

class CostBudgetByOrganizationWidget extends StatelessWidget {
  const CostBudgetByOrganizationWidget({
    super.key,
    required this.organizationId,
    required this.costBudgets,
    required this.threshold,
  });

  final String organizationId;
  final List<CostBudgetEntity> costBudgets;
  final ThresholdEntity threshold;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w),
      padding: EdgeInsets.only(bottom: 10.h),
      decoration: BoxDecoration(
        color: context.colors.primaryBackgroundColor,
        border: Border.all(
          color: context.colors.borderColor,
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
            height: 35.h,
            padding: const EdgeInsets.only(left: 12),
            decoration: BoxDecoration(
              color: CostBudgetUtil.determineBucketColor(
                context,
                costBudgets,
                threshold,
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                organizationId,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          ...List.generate(costBudgets.length, (index) {
            final costBudget = costBudgets[index];
            return CostBudgetByOrganizationItemWidget(
              organizationId: organizationId,
              costBudget: costBudget,
              threshold: threshold,
            );
          }),
        ],
      ),
    );
  }
}
