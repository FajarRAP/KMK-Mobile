import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../common/utils/number_util.dart';
import '../../../../../../../core/configs/theme/app_colors.dart';
import '../../../../../../common/utils/formatter_util.dart';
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

  Widget _buildTotal(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 5.w,
        vertical: 18.h,
      ),
      child: Row(
        spacing: 8.w,
        children: [
          SizedBox(
            width: 130.w,
            child: Text(
              building.rate,
              style: TextStyle(
                color: MapColorUtil.instance.mapColor(
                  building.rate,
                  productionThreshold,
                ),
                fontSize: 30.sp,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.02,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text:
                            '${FormatterUtil.formatNumberToString(building.result.toDouble())} ',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: context.colors.resultTextColor,
                          fontSize: 16,
                          letterSpacing: -0.02,
                        ),
                      ),
                      TextSpan(
                        text:
                            '/ ${FormatterUtil.formatNumberToString(building.plan.toDouble())}',
                        style: const TextStyle(
                          color: AppColors.softGreyColor,
                          fontSize: 12,
                          letterSpacing: -0.02,
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                TweenAnimationBuilder<double>(
                  tween: Tween<double>(
                    begin: 0.0,
                    end: NumberUtil.calculateDecimalRatio(
                      building.result.toString(),
                      building.plan.toString(),
                    ),
                  ),
                  duration: const Duration(milliseconds: 800),
                  curve: Curves.easeOut,
                  builder: (context, value, child) {
                    return LinearProgressIndicator(
                      backgroundColor: context.colors.linearProgressBgColor,
                      minHeight: 14,
                      borderRadius: BorderRadius.circular(20),
                      value: value,
                      valueColor: AlwaysStoppedAnimation(
                        MapColorUtil.instance.mapColor(
                          building.rate,
                          productionThreshold,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOthers(BuildContext context) {
    final textColor = MapColorUtil.instance.mapColor(
      building.rate,
      productionThreshold,
    );

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: context.cardDecoration.copyWith(
          color: context.colors.cardColor,
          boxShadow: cardBoxShadow25,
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
              child: Row(
                spacing: 8,
                children: [
                  Expanded(
                    flex: 3,
                    child: Text(
                      building.rate,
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
                                text: building.result.toFormattedString,
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  color: context.colors.onSurfaceSoft,
                                  fontSize: 16,
                                  letterSpacing: -0.03,
                                ),
                              ),
                              TextSpan(
                                text: ' / ${building.plan.toFormattedString}',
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
                            building.rate,
                            productionThreshold,
                          ),
                          result: '${building.result}',
                          target: '${building.plan}',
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

  @override
  Widget build(BuildContext context) {
    return building.building == 'TOTAL'
        ? _buildTotal(context)
        : _buildOthers(context);
  }
}
