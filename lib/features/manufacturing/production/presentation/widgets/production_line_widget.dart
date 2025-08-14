import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kmk/common/utils/formatter_util.dart';
import 'package:kmk/features/manufacturing/production/domain/entities/production_line_entity.dart';

import '../../../../../common/utils/number_util.dart';
import '../../../../../core/configs/theme/app_colors.dart';
import '../../../../../core/enums/enums.dart';

class ProductionLineWidget extends StatelessWidget {
  final ProductionLineEntity lines;

  const ProductionLineWidget({super.key, required this.lines});

  @override
  Widget build(BuildContext context) {
    return lines.line == 'TOTAL'
        ? Container(
            padding: EdgeInsets.symmetric(vertical: 18.h),
            child: Row(
              spacing: 17.w,
              children: [
                SizedBox(
                  width: 120.w,
                  child: Text(
                    lines.rate,
                    style: TextStyle(
                      color: AppColors.blackKMK,
                      // lines.rate == 'N/A'
                      //     ? AppColors.blackKMK
                      //     : switch (lines.color) {
                      //         ThresholdColor.green => AppColors.greenKMK,
                      //         ThresholdColor.yellow => AppColors.yellowKMK,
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
                                  '${FormatterUtil.formatNumberToString(lines.result)} ',
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                                color: AppColors.blackColor,
                                fontSize: 16,
                                letterSpacing: -0.02,
                              ),
                            ),
                            TextSpan(
                              text:
                                  '/ ${FormatterUtil.formatNumberToString(lines.plan)}',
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
                            lines.result.toString(),
                            lines.plan.toString(),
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
                            valueColor: switch (lines.color) {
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
        : Container(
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
                      lines.line,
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
                          lines.rate,
                          style: TextStyle(
                            color: AppColors.blackKMK,
                            //  lines.rate == 'N/A'
                            //     ? AppColors.blackKMK
                            //     : switch (lines.color) {
                            //         ThresholdColor.green => AppColors.greenKMK,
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
                                        '${FormatterUtil.formatNumberToString(lines.result)} ',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.blackColor,
                                      fontSize: 16,
                                      letterSpacing: -0.03,
                                    ),
                                  ),
                                  TextSpan(
                                    text:
                                        '/ ${FormatterUtil.formatNumberToString(lines.plan)}',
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
                                  lines.result.toString(),
                                  lines.plan.toString(),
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
                                  valueColor: switch (lines.color) {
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
          );
  }
}
