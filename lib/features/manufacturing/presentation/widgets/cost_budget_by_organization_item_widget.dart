import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/utils/formatter_util.dart';
import '../../../../common/utils/map_color_util.dart';
import '../../../../common/utils/number_util.dart';
import '../../../../core/configs/assets/app_vectors.dart';
import '../../../../core/configs/router/app_router.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/cost_budget_entity.dart';

class CostBudgetByOrganizationItemWidget extends StatelessWidget {
  const CostBudgetByOrganizationItemWidget({
    super.key,
    required this.organizationId,
    required this.costBudget,
    required this.threshold,
  });

  final String organizationId;
  final CostBudgetEntity costBudget;
  final ThresholdEntity threshold;

  @override
  Widget build(BuildContext context) {
    final textColor = MapColorUtil.instance.mapColor(
      costBudget.rate,
      threshold,
    );

    return GestureDetector(
      onTap: () {
        context.pushNamed(
          costBudgetDetailRoute,
          queryParameters: {
            'orgId': organizationId,
            'category': costBudget.type,
          },
        );
      },
      child: Container(
        margin: const EdgeInsets.fromLTRB(10, 10, 10, 0),
        decoration: BoxDecoration(
          color: context.colors.cardColor,
          border: Border.all(color: context.colors.borderColor, width: 0.7),
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
                blurRadius: 25, color: Colors.black.withValues(alpha: 0.2)),
            BoxShadow(
              blurRadius: 10,
              color: Colors.black.withValues(alpha: 0.05),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border(
                  bottom:
                      BorderSide(color: context.colors.cardColor, width: 0.5),
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                child: Text(
                  FormatterUtil.capitalizeFirstLetter(costBudget.type),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: context.colors.resultTextColor,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                spacing: 12,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 50.w,
                        height: 50.h,
                        decoration: BoxDecoration(
                          color: context.colors.neutral100KMKColor,
                          borderRadius: BorderRadius.circular(6.48.r),
                        ),
                        child: Center(
                            child: switch (costBudget.type) {
                          'labor' => SvgPicture.asset(
                              AppVectors.laborIcon,
                              width: 30.dg,
                              colorFilter: ColorFilter.mode(
                                context.colors.costBudgetIconColor,
                                BlendMode.srcIn,
                              ),
                            ),
                          'material' => SvgPicture.asset(
                              AppVectors.materialIcon,
                              width: 24.dg,
                              colorFilter: ColorFilter.mode(
                                context.colors.costBudgetIconColor,
                                BlendMode.srcIn,
                              ),
                            ),
                          'overhead' => SvgPicture.asset(
                              AppVectors.overheadIcon,
                              width: 18.dg,
                              colorFilter: ColorFilter.mode(
                                context.colors.costBudgetIconColor,
                                BlendMode.srcIn,
                              ),
                            ),
                          _ => const SizedBox.shrink()
                        }),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        flex: 2,
                        child: Text(
                          costBudget.rate,
                          style: TextStyle(
                            color: textColor == context.colors.greyKMK
                                ? context.colors.resultTextColor
                                : textColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 18.sp,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 4,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 3.h,
                          children: [
                            Text(
                              'Actual / Budget',
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: context.colors.resultTextColor,
                              ),
                            ),
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                TweenAnimationBuilder<double>(
                                  tween: Tween<double>(
                                    begin: 0.0,
                                    end: NumberUtil.calculateDecimalRatio(
                                      costBudget.result.toString(),
                                      costBudget.plan.toString(),
                                    ),
                                  ),
                                  duration: const Duration(milliseconds: 800),
                                  curve: Curves.easeOut,
                                  builder: (context, value, child) {
                                    return LinearProgressIndicator(
                                      backgroundColor:
                                          context.colors.linearProgressBgColor,
                                      minHeight: 14,
                                      borderRadius: BorderRadius.circular(20),
                                      value: value,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                          MapColorUtil.instance.mapColor(
                                        costBudget.rate,
                                        threshold,
                                      )),
                                    );
                                  },
                                ),
                                Text(
                                  '\$${costBudget.result} / \$${costBudget.plan}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                    fontSize: 12.sp,
                                    letterSpacing: -0.03,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
