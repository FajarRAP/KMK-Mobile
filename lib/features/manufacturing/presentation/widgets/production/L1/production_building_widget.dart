import 'package:flutter/material.dart';

import '../../../../../../common/utils/map_color_util.dart';
import '../../../../../../core/configs/constants/constants.dart';
import '../../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../../core/presentation/widgets/animated_linear_progress_indicator.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../domain/entities/production_building_entity.dart';

class ProductionBuildingWidget extends StatelessWidget {
  const ProductionBuildingWidget({
    super.key,
    this.onTap,
    required this.building,
    required this.productionThreshold,
  });

  final void Function()? onTap;
  final ProductionBuildingEntity building;
  final ThresholdEntity productionThreshold;

  @override
  Widget build(BuildContext context) {
    final textColor = MapColorUtil.instance.mapColor(
      building.rate,
      productionThreshold,
    );

    return building.building == 'TOTAL'
        ? _TotalWidget(building: building, textColor: textColor)
        : GestureDetector(
            onTap: onTap,
            child: _OtherWidget(building: building, textColor: textColor),
          );
  }
}

class _TotalWidget extends StatelessWidget {
  const _TotalWidget({
    required this.building,
    required this.textColor,
  });

  final ProductionBuildingEntity building;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 6,
        vertical: 20,
      ),
      child: _Content(
        color: textColor,
        rate: building.rate,
        result: building.result,
        plan: building.plan,
      ),
    );
  }
}

class _OtherWidget extends StatelessWidget {
  const _OtherWidget({
    required this.building,
    required this.textColor,
  });

  final ProductionBuildingEntity building;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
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
              building.building,
              style: TextStyle(
                fontSize: 14,
                color: context.colors.onSurfaceSoft,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: _Content(
              color: textColor,
              rate: building.rate,
              result: building.result,
              plan: building.plan,
            ),
          ),
        ],
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({
    required this.rate,
    required this.result,
    required this.plan,
    this.color,
  });

  final String rate;
  final num result;
  final num plan;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      children: [
        Expanded(
          flex: 3,
          child: Text(
            rate,
            style: TextStyle(
              color: color == context.colors.greyKMK
                  ? context.colors.resultTextColor
                  : color,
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
                      text: result.toFormattedString,
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: context.colors.onSurfaceSoft,
                        fontSize: 16,
                        letterSpacing: -0.03,
                      ),
                    ),
                    TextSpan(
                      text: ' / ${plan.toFormattedString}',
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
                color: color,
                result: '$result',
                target: '$plan',
              ),
            ],
          ),
        ),
      ],
    );
  }
}
