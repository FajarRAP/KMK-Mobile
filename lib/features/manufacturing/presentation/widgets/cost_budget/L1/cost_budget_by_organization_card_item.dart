import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../common/utils/map_color_util.dart';
import '../../../../../../core/configs/assets/app_vectors.dart';
import '../../../../../../core/configs/constants/constants.dart';
import '../../../../../../core/configs/router/app_router.dart';
import '../../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../../core/presentation/widgets/animated_linear_progress_indicator.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../domain/entities/cost_budget_entity.dart';

class CostBudgetByOrganizationCardItem extends StatelessWidget {
  const CostBudgetByOrganizationCardItem({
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
      onTap: () => context.pushNamed(
        costBudgetDetailRoute,
        queryParameters: {
          'orgId': organizationId,
          'category': costBudget.type,
        },
      ),
      child: Container(
        decoration: context.cardDecoration.copyWith(
          borderRadius: BorderRadius.circular(10),
          boxShadow: BoxShadows.cardBoxShadow25,
          color: context.colors.cardColor,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: context.colors.borderColor,
                    width: .5,
                  ),
                ),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(10),
                ),
              ),
              child: Text(
                costBudget.type.toTitleCase,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: context.colors.resultTextColor,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: context.colors.neutral100KMKColor,
                    ),
                    height: 50,
                    width: 50,
                    child: switch (costBudget.type) {
                      'labor' => SvgPicture.asset(
                          AppVectors.laborIcon,
                          colorFilter: ColorFilter.mode(
                            context.colors.costBudgetIconColor,
                            BlendMode.srcIn,
                          ),
                        ),
                      'material' => SvgPicture.asset(
                          AppVectors.materialIcon,
                          colorFilter: ColorFilter.mode(
                            context.colors.costBudgetIconColor,
                            BlendMode.srcIn,
                          ),
                        ),
                      'overhead' => SvgPicture.asset(
                          AppVectors.overheadIcon,
                          colorFilter: ColorFilter.mode(
                            context.colors.costBudgetIconColor,
                            BlendMode.srcIn,
                          ),
                        ),
                      _ => const SizedBox.shrink()
                    },
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 2,
                    child: Text(
                      costBudget.rate,
                      style: TextStyle(
                        color: textColor == context.colors.greyKMK
                            ? context.colors.resultTextColor
                            : textColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 4,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 3,
                      children: [
                        Text(
                          'Actual / Budget',
                          style: TextStyle(
                            fontSize: 12,
                            color: context.colors.resultTextColor,
                          ),
                        ),
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            AnimatedLinearProgressIndicator(
                              result: costBudget.result,
                              target: costBudget.plan,
                              color: textColor,
                            ),
                            Text(
                              _parseResult(costBudget.result, costBudget.plan),
                              style: const TextStyle(
                                fontWeight: FontWeight.w400,
                                color: Colors.white,
                                fontSize: 12,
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
            ),
          ],
        ),
      ),
    );
  }
}

String _parseResult(String result, String plan) {
  if (result == '-' || plan == '-') {
    return '- / -';
  }

  return '\$$result / \$$plan';
}
