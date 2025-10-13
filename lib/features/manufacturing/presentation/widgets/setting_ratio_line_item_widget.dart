import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/utils/map_color_util.dart';
import '../../../../common/utils/number_util.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/setting_ratio_by_building_entity.dart';

class SettingRatioLineItemWidget extends StatelessWidget {
  const SettingRatioLineItemWidget({
    super.key,
    required this.settingRatioByBuilding,
    required this.threshold,
  });

  final SettingRatioByBuildingEntity settingRatioByBuilding;
  final ThresholdEntity threshold;

  double _calculateAverageSettingDays() {
    if (settingRatioByBuilding.result == 0 &&
        settingRatioByBuilding.plan == 0) {
      return 0.0;
    }

    return (settingRatioByBuilding.result / settingRatioByBuilding.plan);
  }

  Container _buildTotal() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10.h),
      padding: EdgeInsets.symmetric(
        horizontal: 5.w,
        vertical: 18.h,
      ),
      child: Row(
        spacing: 8.w,
        children: [
          SizedBox(
            width: 120.w,
            child: Text(
              settingRatioByBuilding.rate,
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
                // Text.rich(
                //   TextSpan(
                //     children: [
                //       TextSpan(
                //         text:
                //             '${FormatterUtil.formatNumberToString(settingRatioByBuilding.result)} ',
                //         style: TextStyle(
                //           fontWeight: FontWeight.w500,
                //           color: AppColors.blackColor,
                //           fontSize: 16.sp,
                //           letterSpacing: -0.02,
                //         ),
                //       ),
                //       TextSpan(
                //         text:
                //             '/ ${FormatterUtil.formatNumberToString(settingRatioByBuilding.plan)}',
                //         style: TextStyle(
                //           color: AppColors.softGreyColor,
                //           fontSize: 12.sp,
                //           letterSpacing: -0.02,
                //         ),
                //       ),
                //     ],
                //   ),
                //   textAlign: TextAlign.center,
                // ),
                Text(
                  'Average Setting Days',
                  style: TextStyle(
                    color: AppColors.blackColor,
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
                          settingRatioByBuilding.result.toString(),
                          settingRatioByBuilding.plan.toString(),
                        ),
                      ),
                      duration: const Duration(milliseconds: 800),
                      curve: Curves.easeOut,
                      builder: (context, value, child) {
                        return LinearProgressIndicator(
                          backgroundColor: AppColors.linearProgressBgColor,
                          minHeight: 14.h,
                          borderRadius: BorderRadius.circular(20.r),
                          value: value,
                          valueColor: AlwaysStoppedAnimation(
                            MapColorUtil.mapColor(
                              context,
                              settingRatioByBuilding.rate,
                              threshold,
                            ),
                          ),
                        );
                      },
                    ),
                    Text(
                      '${_calculateAverageSettingDays()} Days',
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

  Container _buildOthers(BuildContext context) {
    final averageSettingDays = _calculateAverageSettingDays();

    return Container(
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
                settingRatioByBuilding.line,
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
                    settingRatioByBuilding.rate,
                    style: TextStyle(
                      color: MapColorUtil.mapColor(
                        context,
                        settingRatioByBuilding.rate,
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
                      // Text.rich(
                      //   TextSpan(
                      //     children: [
                      //       TextSpan(
                      //         text:
                      //             '${FormatterUtil.formatNumberToString(settingRatioByBuilding.result)} ',
                      //         style: TextStyle(
                      //           fontWeight: FontWeight.w500,
                      //           color: AppColors.blackColor,
                      //           fontSize: 16.sp,
                      //           letterSpacing: -0.03,
                      //         ),
                      //       ),
                      //       TextSpan(
                      //         text:
                      //             '/ ${FormatterUtil.formatNumberToString(settingRatioByBuilding.plan)}',
                      //         style: TextStyle(
                      //           color: AppColors.softGreyColor,
                      //           fontSize: 12.sp,
                      //           letterSpacing: -0.03,
                      //         ),
                      //       ),
                      //     ],
                      //   ),
                      //   textAlign: TextAlign.center,
                      // ),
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
                                settingRatioByBuilding.result.toString(),
                                settingRatioByBuilding.plan.toString(),
                              ),
                            ),
                            duration: const Duration(milliseconds: 800),
                            curve: Curves.easeOut,
                            builder: (context, value, child) {
                              return LinearProgressIndicator(
                                backgroundColor:
                                    AppColors.linearProgressBgColor,
                                minHeight: 14.h,
                                borderRadius: BorderRadius.circular(20.r),
                                value: value,
                                valueColor: AlwaysStoppedAnimation(
                                  MapColorUtil.mapColor(
                                    context,
                                    settingRatioByBuilding.rate,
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return settingRatioByBuilding.line != 'TOTAL'
        ? _buildOthers(context)
        : const SizedBox.shrink();
  }
}
