import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/configs/theme/app_colors.dart';
import '../../../../common/utils/formatter_util.dart';
import '../../../../common/utils/map_color_util.dart';
import '../../../../common/utils/number_util.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/production_by_building_entity.dart';

class ProductionByBuildingCardWidget extends StatelessWidget {
  final ProductionByBuildingEntity productionByBuilding;
  final ThresholdEntity productionThreshold;

  const ProductionByBuildingCardWidget({
    super.key,
    required this.productionByBuilding,
    required this.productionThreshold,
  });

  Container _buildTotal() {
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
              productionByBuilding.rate,
              style: TextStyle(
                color: AppColors.blackKMK,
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
                            '${FormatterUtil.formatNumberToString(productionByBuilding.result.toDouble())} ',
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          color: AppColors.blackColor,
                          fontSize: 16,
                          letterSpacing: -0.02,
                        ),
                      ),
                      TextSpan(
                        text:
                            '/ ${FormatterUtil.formatNumberToString(productionByBuilding.plan.toDouble())}',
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
                    end: productionByBuilding.rate.toDouble,
                  ),
                  duration: const Duration(milliseconds: 800),
                  curve: Curves.easeOut,
                  builder: (context, value, child) {
                    return LinearProgressIndicator(
                      backgroundColor: AppColors.linearProgressBgColor,
                      minHeight: 14,
                      borderRadius: BorderRadius.circular(20),
                      value: value,
                      valueColor: AlwaysStoppedAnimation(
                        MapColorUtil.instance.mapColor(
                          productionByBuilding.rate,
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

  Container _buildOthers(BuildContext context) {
    final textColor = MapColorUtil.instance
        .mapColor(productionByBuilding.rate, productionThreshold);

    return Container(
      margin: EdgeInsets.only(top: 10.h),
      decoration: BoxDecoration(
        color: context.colors.cardColor,
        border: Border.all(color: context.colors.borderColor, width: 0.7),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            blurRadius: 25,
            color: Colors.black.withValues(alpha: 0.2),
          ),
          BoxShadow(
            blurRadius: 10,
            color: Colors.black.withValues(alpha: 0.05),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 25,
            padding: const EdgeInsets.only(left: 12),
            decoration: BoxDecoration(
              color: context.colors.cardColor,
              border: Border(
                bottom: BorderSide(
                  color: context.colors.borderColor,
                  width: 0.5,
                ),
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                productionByBuilding.line,
                style: TextStyle(
                  fontSize: 14,
                  color: context.colors.resultTextColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(14.w, 25.h, 20.w, 17.h),
            child: Row(
              spacing: 8.w,
              children: [
                SizedBox(
                  width: 130.w,
                  child: Text(
                    productionByBuilding.rate,
                    style: TextStyle(
                      color: textColor == context.colors.greyKMK
                          ? context.colors.resultTextColor
                          : textColor,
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
                                  '${FormatterUtil.formatNumberToString(productionByBuilding.result.toDouble())} ',
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                color: context.colors.resultTextColor,
                                fontSize: 16,
                                letterSpacing: -0.03,
                              ),
                            ),
                            TextSpan(
                              text:
                                  '/ ${FormatterUtil.formatNumberToString(productionByBuilding.plan.toDouble())}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                                color: AppColors.softGreyColor,
                                fontSize: 12,
                                letterSpacing: -0.03,
                              ),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 6.h),
                      TweenAnimationBuilder<double>(
                        tween: Tween<double>(
                          begin: 0.0,
                          end: NumberUtil.calculateDecimalRatio(
                            productionByBuilding.result.toString(),
                            productionByBuilding.plan.toString(),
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
                            valueColor: AlwaysStoppedAnimation(
                              MapColorUtil.instance.mapColor(
                                productionByBuilding.rate,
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
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return productionByBuilding.line != 'TOTAL'
        ? _buildOthers(context)
        : const SizedBox.shrink();
  }
}
