import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/configs/theme/app_colors.dart';
import 'cost_budget_by_organization_item_empty_widget.dart';

class CostBudgetByOrganizationEmptyWidget extends StatelessWidget {
  CostBudgetByOrganizationEmptyWidget({
    super.key,
    required this.organizationId,
  });

  final String organizationId;

  final costBudgets = ['labor', 'material', 'overhead'];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w),
      padding: EdgeInsets.only(bottom: 10.h),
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
            height: 35.h,
            padding: const EdgeInsets.only(left: 12),
            decoration: const BoxDecoration(
              color: AppColors.greyKMK,
              borderRadius: BorderRadius.only(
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
            return CostBudgetByOrganizationItemEmptyWidget(
              organizationId: organizationId,
              type: costBudgets[index],
            );
          }),
        ],
      ),
    );
  }
}
