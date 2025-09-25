import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/utils/map_color_util.dart';
import '../../../../common/utils/number_util.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../domain/entities/setting_ratio_by_building_entity.dart';

class SettingRatioLineItemWidget extends StatelessWidget {
  final SettingRatioByBuildingEntity settingRatioByBuilding;
  final ThresholdEntity threshold;

  const SettingRatioLineItemWidget({
    super.key,
    required this.settingRatioByBuilding,
    required this.threshold,
  });

  @override
  Widget build(BuildContext context) {
    return settingRatioByBuilding.line == 'TOTAL'
        ? _buildTotal()
        : _buildOthers();
  }

  Container _buildTotal() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 5.w,
        vertical: 18.h,
      ),
      child: Row(
        spacing: 2.w,
        children: [
          SizedBox(
            width: 120.w,
            child: Text(
              settingRatioByBuilding.rate,
              style: TextStyle(
                color: MapColorUtil.mapColor(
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

  Container _buildOthers() {
    return Container(
      margin: EdgeInsets.only(top: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderColor, width: 0.7),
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
              color: Colors.white,
              border: Border(
                bottom: BorderSide(
                  color: AppColors.borderColor,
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
                  color: AppColors.blackKMK,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(14.w, 25.h, 20.w, 17.h),
            child: Row(
              children: [
                SizedBox(
                  width: 122.h,
                  child: Text(
                    settingRatioByBuilding.rate,
                    style: TextStyle(
                      color: MapColorUtil.mapColor(
                        settingRatioByBuilding.rate,
                        threshold,
                      ),
                      fontSize: 28.sp,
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
                                backgroundColor:
                                    AppColors.linearProgressBgColor,
                                minHeight: 14.h,
                                borderRadius: BorderRadius.circular(20.r),
                                value: value,
                                valueColor: AlwaysStoppedAnimation(
                                  MapColorUtil.mapColor(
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
          ),
        ],
      ),
    );
  }

  String _calculateAverageSettingDays() {
    return (settingRatioByBuilding.result / settingRatioByBuilding.plan)
        .toStringAsFixed(1);
  }
}
