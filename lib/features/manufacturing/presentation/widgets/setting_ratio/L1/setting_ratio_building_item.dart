import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../common/utils/map_color_util.dart';
import '../../../../../../core/configs/constants/constants.dart';
import '../../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../../core/presentation/widgets/animated_linear_progress_indicator.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../domain/entities/setting_ratio_by_organization_entity.dart';

class SettingRatioBuildingItem extends StatelessWidget {
  const SettingRatioBuildingItem({
    super.key,
    required this.building,
    required this.threshold,
    required this.onTap,
  });

  final BuildingEntity building;
  final ThresholdEntity threshold;
  final void Function() onTap;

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
                  threshold,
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
                Text(
                  'Average Setting Days',
                  style: TextStyle(
                    color: context.colors.resultTextColor,
                    fontSize: 14.sp,
                    letterSpacing: -0.02,
                  ),
                ),
                SizedBox(height: 6.h),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    TweenAnimationBuilder<double>(
                      tween: Tween<double>(
                        begin: 0.0,
                        end: building.result,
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
                            valueColor: AlwaysStoppedAnimation(MapColorUtil
                                .instance
                                .mapColor(building.rate, threshold)));
                      },
                    ),
                    Text(
                      building.result == 0.0 ? '0' : '${building.result} Days',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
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
    );
  }

  Widget _buildOthers(BuildContext context) {
    final textColor = MapColorUtil.instance.mapColor(
      building.rate,
      threshold,
    );

    return GestureDetector(
      onTap: onTap,
      child: Container(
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
                        Text(
                          'Average Setting Days',
                          style: TextStyle(
                            color: context.colors.resultTextColor,
                            fontSize: 14,
                            letterSpacing: -0.02,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            AnimatedLinearProgressIndicator(
                              result: '-',
                              target: '${building.result}',
                              end: building.result,
                              color: MapColorUtil.instance.mapColor(
                                building.rate,
                                threshold,
                              ),
                            ),
                            Text(
                              building.result == 0.0
                                  ? '0'
                                  : '${building.result} Days',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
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

  @override
  Widget build(BuildContext context) {
    return building.building == 'TOTAL'
        ? _buildTotal(context)
        : _buildOthers(context);
  }
}
