import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../common/utils/map_color_util.dart';
import '../../../../../core/configs/theme/app_colors.dart';
import '../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../domain/entities/fotp_by_org_entity.dart';
import 'status_widget.dart';

class FotpCardWidget extends StatelessWidget {
  const FotpCardWidget({
    super.key,
    required this.orgId,
    required this.fotpsData,
    required this.fotpThresholds,
  });

  final String orgId;
  final List<FotpByOrgEntity> fotpsData;
  final List<ThresholdEntity> fotpThresholds;

  // Helper for finding corresponding threshold
  ThresholdEntity _findThreshold(
    List<ThresholdEntity> fotpThresholds,
    String thresholdName,
  ) {
    return fotpThresholds.singleWhere(
      (threshold) => threshold.thresholdName == thresholdName,
    );
  }

  @override
  Widget build(BuildContext context) {
    log('build fotp card...');

    final fotp = fotpsData[0];
    final overtime = fotpsData[1];

    final fotpThreshold = _findThreshold(fotpThresholds, 'FOTP');
    final overtimeThreshold = _findThreshold(fotpThresholds, 'Overtime');

    final fotpColor = MapColorUtil.mapColor(fotp.rate, fotpThreshold);
    final overtimeColor =
        MapColorUtil.mapColor(overtime.rate, overtimeThreshold);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 20.w,
        vertical: 10.h,
      ),
      child: Column(
        spacing: 10.h,
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: AppColors.borderColor, width: 0.7.dg),
              borderRadius: BorderRadius.circular(10.r),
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
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: fotpColor,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10),
                    ),
                  ),
                  child: Text(
                    orgId,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(15.w, 10.h, 15.w, 7.h),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            spacing: 10.h,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'FOTP',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                fotp.rate,
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            spacing: 10.h,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Overtime',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text:
                                          '\$${overtime.result.toThousandSeparator}/',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.blackColor,
                                        fontSize: 18.sp,
                                      ),
                                    ),
                                    TextSpan(
                                      text:
                                          '\$${overtime.plan.toThousandSeparator}',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.softGreyColor,
                                        fontSize: 14.sp,
                                      ),
                                    ),
                                  ],
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                          Text(
                            overtime.result.toDouble > overtime.plan.toDouble
                                ? 'Over Budget'
                                : overtime.result.toDouble <
                                        overtime.plan.toDouble
                                    ? 'Under Budget'
                                    : 'On Budget',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: overtimeColor,
                              fontSize: 12.sp,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      Column(
                        spacing: 5.h,
                        children: [
                          Text(
                            '(Total Production - Total Delay) / Total Production',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: AppColors.blackKMK,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox(
                                width: 269.w,
                                child: TweenAnimationBuilder<double>(
                                  tween: Tween<double>(
                                    begin: 0.0,
                                    end: fotp.plan.toDouble == 0.0
                                        ? 0.0
                                        : fotp.result.toDouble /
                                            fotp.plan.toDouble,
                                  ),
                                  duration: const Duration(milliseconds: 800),
                                  curve: Curves.easeOut,
                                  builder: (context, value, child) {
                                    return LinearProgressIndicator(
                                      backgroundColor:
                                          AppColors.linearProgressBgColor,
                                      minHeight: 14.h,
                                      borderRadius: BorderRadius.circular(20),
                                      value: value,
                                      valueColor:
                                          AlwaysStoppedAnimation(fotpColor),
                                    );
                                  },
                                ),
                              ),
                              Text(
                                '${fotp.result.toThousandSeparator} / ${fotp.plan.toThousandSeparator}',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: -0.03,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      Container(
                        decoration: const BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: AppColors.borderColor,
                              width: 0.7,
                            ),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Header
                            Container(
                              height: 33,
                              decoration: const BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(10),
                                  topRight: Radius.circular(10),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      '%',
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.blackKMK,
                                      ),
                                      textAlign: TextAlign.start,
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      'Prs',
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.blackKMK,
                                      ),
                                      textAlign: TextAlign.start,
                                    ),
                                  ),
                                  Expanded(
                                    flex: 6,
                                    child: Text(
                                      'Detail',
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.blackKMK,
                                      ),
                                      textAlign: TextAlign.start,
                                    ),
                                  ),
                                  Expanded(
                                    flex: 4,
                                    child: Text(
                                      'Status',
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.blackKMK,
                                      ),
                                      textAlign: TextAlign.start,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (fotp.issue.isEmpty)
                              Container(
                                padding: EdgeInsets.symmetric(vertical: 5.h),
                                decoration: const BoxDecoration(
                                  border: Border(
                                    top: BorderSide(
                                      width: 0.5,
                                      color: AppColors.borderColor,
                                    ),
                                  ),
                                ),
                                child: Text(
                                  'DATA DETAIL ISSUE NOT FOUND',
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: AppColors.blackKMK,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              )
                            else
                              ...List.generate(
                                fotp.issue.length,
                                (index) {
                                  final issue = fotp.issue[index];

                                  return Container(
                                    decoration: const BoxDecoration(
                                      border: Border(
                                        top: BorderSide(
                                          width: 0.5,
                                          color: AppColors.borderColor,
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 3,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 8,
                                            ),
                                            child: Text(
                                              issue.rate,
                                              style: TextStyle(
                                                fontSize: 12.sp,
                                                color: AppColors.blackKMK,
                                                fontWeight: FontWeight.w400,
                                              ),
                                              textAlign: TextAlign.start,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 3,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 8,
                                            ),
                                            child: Text(
                                              issue.pairs.toThousandSeparator,
                                              style: TextStyle(
                                                fontSize: 12.sp,
                                                color: AppColors.blackKMK,
                                                fontWeight: FontWeight.w400,
                                              ),
                                              textAlign: TextAlign.start,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 6,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 8,
                                            ),
                                            child: GestureDetector(
                                              onTap: () => showDialog(
                                                context: context,
                                                barrierColor: Colors.black
                                                    .withValues(alpha: 0.8),
                                                animationStyle:
                                                    const AnimationStyle(
                                                  curve: Curves.easeInOut,
                                                  duration: Duration(
                                                    milliseconds: 200,
                                                  ),
                                                ),
                                                builder: (context) =>
                                                    _buildIssueAndResolutionDialog(
                                                  context,
                                                  issue.issueDesc,
                                                  issue.resolution,
                                                ),
                                              ),
                                              child: Text(
                                                'Issue & Resolution',
                                                style: TextStyle(
                                                  fontSize: 12.sp,
                                                  color: AppColors.greenKMK,
                                                  fontWeight: FontWeight.w500,
                                                  decoration:
                                                      TextDecoration.underline,
                                                  decorationColor:
                                                      AppColors.greenKMK,
                                                  letterSpacing: -0.03,
                                                ),
                                                textAlign: TextAlign.start,
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 4,
                                          child:
                                              StatusWidget(title: issue.status),
                                        ),
                                      ],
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
          ),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: AppColors.borderColor, width: 0.7.dg),
              borderRadius: BorderRadius.circular(10.r),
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
            child: fotp.detail.isEmpty
                ? Container(
                    padding: EdgeInsets.symmetric(vertical: 5.h),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          width: 0.5,
                          color: AppColors.borderColor,
                        ),
                      ),
                    ),
                    child: Text(
                      'DATA DETAIL FOTP NOT FOUND',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.blackKMK,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  )
                : Column(
                    spacing: 10.h,
                    children: List.generate(
                      fotp.detail.length,
                      (index) {
                        final detail = fotp.detail[index];

                        return Container(
                          padding: EdgeInsets.only(bottom: 10.h),
                          decoration: const BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                width: 0.5,
                                color: AppColors.borderColor,
                              ),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                detail.name,
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: AppColors.blackKMK,
                                ),
                              ),
                              Text(
                                detail.result.toThousandSeparator,
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: detail.result.toDouble > 0
                                      ? AppColors.redKMK
                                      : AppColors.blackKMK,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    // [
                    //   Container(
                    //     padding: EdgeInsets.only(bottom: 10.h),
                    //     decoration: const BoxDecoration(
                    //       border: Border(
                    //         bottom: BorderSide(
                    //           width: 0.5,
                    //           color: AppColors.borderColor,
                    //         ),
                    //       ),
                    //     ),
                    //     child: Row(
                    //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //       children: [
                    //         Text(
                    //           'Development Day',
                    //           style: TextStyle(
                    //             fontSize: 12.sp,
                    //             color: AppColors.blackKMK,
                    //           ),
                    //         ),
                    //         Text(
                    //           '0',
                    //           style: TextStyle(
                    //             fontSize: 12.sp,
                    //             color: AppColors.blackKMK,
                    //           ),
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    //   Container(
                    //     padding: EdgeInsets.only(bottom: 10.h),
                    //     decoration: const BoxDecoration(
                    //       border: Border(
                    //         bottom: BorderSide(
                    //           width: 0.5,
                    //           color: AppColors.borderColor,
                    //         ),
                    //       ),
                    //     ),
                    //     child: Row(
                    //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //       children: [
                    //         Text(
                    //           'Ex Factory',
                    //           style: TextStyle(
                    //             fontSize: 12.sp,
                    //             color: AppColors.blackKMK,
                    //           ),
                    //         ),
                    //         Text(
                    //           '0',
                    //           style: TextStyle(
                    //             fontSize: 12.sp,
                    //             color: AppColors.blackKMK,
                    //           ),
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    //   Container(
                    //     padding: EdgeInsets.only(bottom: 10.h),
                    //     decoration: const BoxDecoration(
                    //       border: Border(
                    //         bottom: BorderSide(
                    //           width: 0.5,
                    //           color: AppColors.borderColor,
                    //         ),
                    //       ),
                    //     ),
                    //     child: Row(
                    //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //       children: [
                    //         Text(
                    //           'Material PO Issue Delay',
                    //           style: TextStyle(
                    //             fontSize: 12.sp,
                    //             color: AppColors.blackKMK,
                    //           ),
                    //         ),
                    //         Text(
                    //           '0',
                    //           style: TextStyle(
                    //             fontSize: 12.sp,
                    //             color: AppColors.blackKMK,
                    //           ),
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    //   Container(
                    //     padding: EdgeInsets.only(bottom: 10.h),
                    //     decoration: const BoxDecoration(
                    //       border: Border(
                    //         bottom: BorderSide(
                    //           width: 0.5,
                    //           color: AppColors.borderColor,
                    //         ),
                    //       ),
                    //     ),
                    //     child: Row(
                    //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //       children: [
                    //         Text(
                    //           'Material Setting Delay',
                    //           style: TextStyle(
                    //             fontSize: 12.sp,
                    //             color: AppColors.blackKMK,
                    //           ),
                    //         ),
                    //         Text(
                    //           '0',
                    //           style: TextStyle(
                    //             fontSize: 12.sp,
                    //             color: AppColors.blackKMK,
                    //           ),
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    //   Container(
                    //     padding: EdgeInsets.only(bottom: 10.h),
                    //     decoration: const BoxDecoration(
                    //       border: Border(
                    //         bottom: BorderSide(
                    //           width: 0.5,
                    //           color: AppColors.borderColor,
                    //         ),
                    //       ),
                    //     ),
                    //     child: Row(
                    //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //       children: [
                    //         Text(
                    //           'Onboard Shipping Delay',
                    //           style: TextStyle(
                    //             fontSize: 12.sp,
                    //             color: AppColors.redKMK,
                    //             fontWeight: FontWeight.w600,
                    //           ),
                    //         ),
                    //         Text(
                    //           '3,738',
                    //           style: TextStyle(
                    //             fontSize: 12.sp,
                    //             color: AppColors.redKMK,
                    //             fontWeight: FontWeight.w600,
                    //           ),
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    //   Container(
                    //     padding: EdgeInsets.only(bottom: 10.h),
                    //     decoration: const BoxDecoration(
                    //       border: Border(
                    //         bottom: BorderSide(
                    //           width: 0.5,
                    //           color: AppColors.borderColor,
                    //         ),
                    //       ),
                    //     ),
                    //     child: Row(
                    //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //       children: [
                    //         Text(
                    //           'PO Complete Delay',
                    //           style: TextStyle(
                    //             fontSize: 12.sp,
                    //             color: AppColors.redKMK,
                    //             fontWeight: FontWeight.w600,
                    //           ),
                    //         ),
                    //         Text(
                    //           '17,577',
                    //           style: TextStyle(
                    //             fontSize: 12.sp,
                    //             color: AppColors.redKMK,
                    //             fontWeight: FontWeight.w600,
                    //           ),
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    //   Container(
                    //     padding: EdgeInsets.only(bottom: 10.h),
                    //     decoration: const BoxDecoration(
                    //       border: Border(
                    //         bottom: BorderSide(
                    //           width: 0.5,
                    //           color: AppColors.borderColor,
                    //         ),
                    //       ),
                    //     ),
                    //     child: Row(
                    //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //       children: [
                    //         Text(
                    //           'Samples PO Delay',
                    //           style: TextStyle(
                    //             fontSize: 12.sp,
                    //             color: AppColors.blackKMK,
                    //           ),
                    //         ),
                    //         Text(
                    //           '0',
                    //           style: TextStyle(
                    //             fontSize: 12.sp,
                    //             color: AppColors.blackKMK,
                    //           ),
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    //   Container(
                    //     padding: EdgeInsets.only(bottom: 10.h),
                    //     decoration: const BoxDecoration(
                    //       border: Border(
                    //         bottom: BorderSide(
                    //           width: 0.5,
                    //           color: AppColors.borderColor,
                    //         ),
                    //       ),
                    //     ),
                    //     child: Row(
                    //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //       children: [
                    //         Text(
                    //           'STT Transfer Delay',
                    //           style: TextStyle(
                    //             fontSize: 12.sp,
                    //             color: AppColors.blackKMK,
                    //           ),
                    //         ),
                    //         Text(
                    //           '0',
                    //           style: TextStyle(
                    //             fontSize: 12.sp,
                    //             color: AppColors.blackKMK,
                    //           ),
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    //   Container(
                    //     padding: EdgeInsets.only(bottom: 10.h),
                    //     decoration: const BoxDecoration(
                    //       border: Border(
                    //         bottom: BorderSide(
                    //           width: 0.5,
                    //           color: AppColors.borderColor,
                    //         ),
                    //       ),
                    //     ),
                    //     child: Row(
                    //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //       children: [
                    //         Text(
                    //           'Unplanned STT Transfer Delay',
                    //           style: TextStyle(
                    //             fontSize: 12.sp,
                    //             color: AppColors.blackKMK,
                    //           ),
                    //         ),
                    //         Text(
                    //           '0',
                    //           style: TextStyle(
                    //             fontSize: 12.sp,
                    //             color: AppColors.blackKMK,
                    //           ),
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    // ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildIssueAndResolutionDialog(
    BuildContext context,
    String issueDesc,
    String resolution,
  ) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: Stack(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 34),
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
            child: Scrollbar(
              thickness: 8,
              radius: const Radius.circular(8),
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 15.w,
                    vertical: 20.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    // spacing: 20,
                    children: [
                      Text(
                        'Issue:',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.greenKMK,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 5.h),
                      Text(
                        issueDesc,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.blackKMK,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        'Resolution:',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.greenKMK,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 5.h),
                      Text(
                        resolution,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.blackKMK,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 24,
                height: 24,
                decoration: const BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.close_rounded,
                  size: 20,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
