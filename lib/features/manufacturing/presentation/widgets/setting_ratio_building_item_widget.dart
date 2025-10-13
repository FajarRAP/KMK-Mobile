import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/utils/map_color_util.dart';
import '../../../../common/utils/number_util.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/setting_ratio_by_organization_entity.dart';

class SettingRatioBuildingItemWidget extends StatelessWidget {
  const SettingRatioBuildingItemWidget({
    super.key,
    required this.building,
    required this.threshold,
    required this.onTap,
  });

  final BuildingEntity building;
  final ThresholdEntity threshold;
  final void Function() onTap;

  double _calculateAverageSettingDays() {
    if (building.result == 0 && building.plan == 0) {
      return 0.0;
    }

    return (building.result / building.plan);
  }

  Container _buildTotal(BuildContext context) {
    final averageSettingDays = _calculateAverageSettingDays();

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
                color: MapColorUtil.mapColor(context, building.rate, threshold),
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
                        end: NumberUtil.calculateDecimalRatio(
                          building.result.toString(),
                          building.plan.toString(),
                        ),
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
                                MapColorUtil.mapColor(
                                    context, building.rate, threshold)));
                      },
                    ),
                    Text(
                      averageSettingDays == 0
                          ? averageSettingDays.toInt().toString()
                          : '${averageSettingDays.toStringAsFixed(1)} Days',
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

  GestureDetector _buildOthers(BuildContext context) {
    final averageSettingDays = _calculateAverageSettingDays();

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(top: 10.h),
        decoration: BoxDecoration(
          color: context.colors.cardColor,
          border: Border.all(color: context.colors.borderColor, width: 0.7),
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              blurRadius: 25.r,
              color: Colors.black.withValues(alpha: 0.2),
            ),
            BoxShadow(
              blurRadius: 10.r,
              color: Colors.black.withValues(alpha: 0.05),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              height: 25.h,
              padding: EdgeInsets.only(left: 12.w),
              decoration: BoxDecoration(
                color: context.colors.cardColor,
                border: Border(
                  bottom: BorderSide(
                    color: context.colors.borderColor,
                    width: 0.5.w,
                  ),
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8.r),
                  topRight: Radius.circular(8.r),
                ),
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  building.building,
                  style: TextStyle(
                    fontSize: 14.sp,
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
                      building.rate,
                      style: TextStyle(
                        color: MapColorUtil.mapColor(
                          context,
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
                                end: NumberUtil.calculateDecimalRatio(
                                  building.result.toString(),
                                  building.plan.toString(),
                                ),
                              ),
                              duration: const Duration(milliseconds: 800),
                              curve: Curves.easeOut,
                              builder: (context, value, child) {
                                return LinearProgressIndicator(
                                  backgroundColor:
                                      AppColors.linearProgressBgColor,
                                  minHeight: 14,
                                  borderRadius: BorderRadius.circular(20),
                                  value: value,
                                  valueColor: AlwaysStoppedAnimation(
                                    MapColorUtil.mapColor(
                                      context,
                                      building.rate,
                                      threshold,
                                    ),
                                  ),
                                );
                              },
                            ),
                            Text(
                              averageSettingDays == 0
                                  ? averageSettingDays.toInt().toString()
                                  : '${averageSettingDays.toStringAsFixed(1)} Days',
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
