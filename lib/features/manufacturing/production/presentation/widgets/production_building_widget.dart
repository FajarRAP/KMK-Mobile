import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kmk/common/utils/formatter_util.dart';

import '../../../../../common/utils/number_util.dart';
import '../../../../../core/configs/theme/app_colors.dart';
import '../../../../../core/enums/enums.dart';
import '../../domain/entities/production_building_entity.dart';

class ProductionBuildingWidget extends StatelessWidget {
  final ProductionBuildingEntity building;
  final void Function() onTap;

  const ProductionBuildingWidget({
    super.key,
    required this.building,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return building.building == 'TOTAL'
        ? Container(
            padding: EdgeInsets.symmetric(vertical: 18.h),
            child: Row(
              spacing: 14.w,
              children: [
                SizedBox(
                  width: 125.w,
                  child: Text(
                    building.rate,
                    style: TextStyle(
                      color: AppColors.blackKMK,
                      // building.rate == 'N/A'
                      //     ? AppColors.blackKMK
                      //     : switch (building.color) {
                      //         ThresholdColor.green => AppColors.greenKMK,
                      //         ThresholdColor.yellow => AppColors.yellowKMK,
                      //         ThresholdColor.red => AppColors.redKMK,
                      //         _ => AppColors.greyKMK,
                      //       },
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
                                  '${FormatterUtil.formatNumberToString(building.result)} ',
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                                color: AppColors.blackColor,
                                fontSize: 16,
                                letterSpacing: -0.02,
                              ),
                            ),
                            TextSpan(
                              text:
                                  '/ ${FormatterUtil.formatNumberToString(building.plan)}',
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
                            backgroundColor: AppColors.linearProgressBgColor,
                            minHeight: 14,
                            borderRadius: BorderRadius.circular(20),
                            value: value,
                            valueColor: switch (building.color) {
                              ThresholdColor.green =>
                                const AlwaysStoppedAnimation<Color>(
                                  AppColors.greenKMK,
                                ),
                              ThresholdColor.red =>
                                const AlwaysStoppedAnimation<Color>(
                                  AppColors.redKMK,
                                ),
                              ThresholdColor.yellow =>
                                const AlwaysStoppedAnimation<Color>(
                                  AppColors.yellowKMK,
                                ),
                              _ => const AlwaysStoppedAnimation<Color>(
                                AppColors.greyKMK,
                              ),
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        : GestureDetector(
            onTap: onTap,
            child: Container(
              margin: EdgeInsets.only(top: 10.h),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: AppColors.borderColor, width: 0.7),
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
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      border: Border(
                        bottom: BorderSide(
                          color: AppColors.borderColor,
                          width: 0.5,
                        ),
                      ),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(8),
                        topRight: Radius.circular(8),
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        building.building,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.blackKMK,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(14.w, 25.h, 20.w, 17.h),
                    child: Row(
                      spacing: 14.w,
                      children: [
                        SizedBox(
                          width: 125.w,
                          child: Text(
                            building.rate,
                            style: TextStyle(
                              color: AppColors.blackKMK,
                              //  building.rate == 'N/A'
                              //     ? AppColors.blackKMK
                              //     : switch (building.color) {
                              //         ThresholdColor.green =>
                              //           AppColors.greenKMK,
                              //         ThresholdColor.yellow =>
                              //           AppColors.yellowKMK,
                              //         ThresholdColor.red => AppColors.redKMK,
                              //         _ => AppColors.blackKMK,
                              //       },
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
                                          '${FormatterUtil.formatNumberToString(building.result)} ',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.blackColor,
                                        fontSize: 16,
                                        letterSpacing: -0.03,
                                      ),
                                    ),
                                    TextSpan(
                                      text:
                                          '/ ${FormatterUtil.formatNumberToString(building.plan)}',
                                      style: const TextStyle(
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
                                    valueColor: switch (building.color) {
                                      ThresholdColor.green =>
                                        const AlwaysStoppedAnimation<Color>(
                                          AppColors.greenKMK,
                                        ),
                                      ThresholdColor.red =>
                                        const AlwaysStoppedAnimation<Color>(
                                          AppColors.redKMK,
                                        ),
                                      ThresholdColor.yellow =>
                                        const AlwaysStoppedAnimation<Color>(
                                          AppColors.yellowKMK,
                                        ),
                                      _ => const AlwaysStoppedAnimation<Color>(
                                        AppColors.greyKMK,
                                      ),
                                    },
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
            ),
          );
  }
}
