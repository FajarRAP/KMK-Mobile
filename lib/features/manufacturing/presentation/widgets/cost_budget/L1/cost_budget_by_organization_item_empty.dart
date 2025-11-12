import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../core/configs/assets/app_vectors.dart';
import '../../../../../../core/configs/constants/constants.dart';
import '../../../../../../core/configs/router/app_router.dart';
import '../../../../../../core/presentation/widgets/animated_linear_progress_indicator.dart';
import '../../../../../../core/shared/shared_methods.dart';

class CostBudgetByOrganizationItemEmpty extends StatelessWidget {
  const CostBudgetByOrganizationItemEmpty({
    super.key,
    required this.organizationId,
    required this.type,
  });

  final String organizationId;
  final String type;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushNamed(
          costBudgetDetailRoute,
          queryParameters: {
            'orgId': organizationId,
            'category': type,
          },
        );
      },
      child: Container(
        decoration: context.cardDecoration.copyWith(
          borderRadius: BorderRadius.circular(10),
          boxShadow: BoxShadows.cardBoxShadow25,
          color: context.colors.cardColor,
        ),
        child: Column(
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
                type.toTitleCase,
                style: TextStyle(
                  color: context.colors.resultTextColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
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
                    child: switch (type) {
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
                      'N/A',
                      style: TextStyle(
                        color: context.colors.resultTextColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    flex: 5,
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
                        const Stack(
                          alignment: Alignment.center,
                          children: [
                            AnimatedLinearProgressIndicator(
                              result: '-',
                              target: '-',
                            ),
                            Text(
                              '- / -',
                              style: TextStyle(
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
