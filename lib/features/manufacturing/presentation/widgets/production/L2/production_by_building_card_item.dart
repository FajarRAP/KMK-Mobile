import 'package:flutter/material.dart';

import '../../../../../../common/utils/map_color_util.dart';
import '../../../../../../core/configs/constants/constants.dart';
import '../../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../../core/presentation/widgets/animated_linear_progress_indicator.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../domain/entities/production_by_building_entity.dart';

class ProductionByBuildingCardItem extends StatelessWidget {
  const ProductionByBuildingCardItem({
    super.key,
    required this.productionByBuilding,
    required this.threshold,
  });

  final ProductionByBuildingEntity productionByBuilding;
  final ThresholdEntity threshold;

  @override
  Widget build(BuildContext context) {
    if (productionByBuilding.line == 'TOTAL') {
      return const SizedBox();
    }

    final textColor =
        MapColorUtil.instance.mapColor(productionByBuilding.rate, threshold);

    return Container(
      decoration: context.cardDecoration.copyWith(
        color: context.colors.cardColor,
        boxShadow: BoxShadows.cardBoxShadow25,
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
              color: context.colors.cardColor,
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
              productionByBuilding.line,
              style: TextStyle(
                fontSize: 14,
                color: context.colors.onSurfaceSoft,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              spacing: 8,
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    productionByBuilding.rate,
                    style: TextStyle(
                      color: textColor == context.colors.greyKMK
                          ? context.colors.resultTextColor
                          : textColor,
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.02,
                    ),
                  ),
                ),
                Expanded(
                  flex: 4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text:
                                  productionByBuilding.result.toFormattedString,
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                color: context.colors.resultTextColor,
                                fontSize: 16,
                                letterSpacing: -0.03,
                              ),
                            ),
                            TextSpan(
                              text:
                                  ' / ${productionByBuilding.plan.toFormattedString}',
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                color: context.colors.softGreyColor,
                                fontSize: 12,
                                letterSpacing: -0.03,
                              ),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 6),
                      AnimatedLinearProgressIndicator(
                        color: MapColorUtil.instance.mapColor(
                          productionByBuilding.rate,
                          threshold,
                        ),
                        result: '${productionByBuilding.result}',
                        target: '${productionByBuilding.plan}',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
