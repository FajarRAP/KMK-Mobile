import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/configs/theme/app_colors.dart';
import 'status_widget.dart';

class FotpCardWidget extends StatelessWidget {
  const FotpCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.dg),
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
                  decoration: const BoxDecoration(
                    color: AppColors.yellowKMK,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10),
                    ),
                  ),
                  child: Text(
                    'K1',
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
                                '97,23%',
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
                                      text: '\$105,230/',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.blackColor,
                                        fontSize: 18.sp,
                                      ),
                                    ),
                                    TextSpan(
                                      text: '\$54,325',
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
                            'Over Budget',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: AppColors.redKMK,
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
                                child: LinearProgressIndicator(
                                  backgroundColor:
                                      AppColors.linearProgressBgColor,
                                  minHeight: 14.h,
                                  borderRadius: BorderRadius.circular(20),
                                  value: 0.972,
                                  valueColor: const AlwaysStoppedAnimation(
                                    AppColors.yellowKMK,
                                  ),
                                ),
                              ),
                              Text(
                                '749,110 / 770,425',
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
                          children: [
                            // Header
                            Container(
                              height: 33,
                              decoration: const BoxDecoration(
                                // color: AppColors.greyKMK,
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
                                    flex: 5,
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
                                    flex: 3,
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
                            ...List.generate(
                              4,
                              (index) => Container(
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
                                          '2.70%',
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
                                          '17,500',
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
                                      flex: 5,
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
                                                _buildIssueAndResolutionDialog(context),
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
                                    const Expanded(
                                      flex: 3,
                                      child: StatusWidget(title: 'Done'),
                                    ),
                                  ],
                                ),
                              ),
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
            child: Column(
              spacing: 10.h,
              children: [
                Container(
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
                        'Development Day',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.blackKMK,
                        ),
                      ),
                      Text(
                        '0',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.blackKMK,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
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
                        'Ex Factory',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.blackKMK,
                        ),
                      ),
                      Text(
                        '0',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.blackKMK,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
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
                        'Material PO Issue Delay',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.blackKMK,
                        ),
                      ),
                      Text(
                        '0',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.blackKMK,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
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
                        'Material Setting Delay',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.blackKMK,
                        ),
                      ),
                      Text(
                        '0',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.blackKMK,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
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
                        'Onboard Shipping Delay',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.redKMK,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '3,738',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.redKMK,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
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
                        'PO Complete Delay',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.redKMK,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '17,577',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.redKMK,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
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
                        'Samples PO Delay',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.blackKMK,
                        ),
                      ),
                      Text(
                        '0',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.blackKMK,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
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
                        'STT Transfer Delay',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.blackKMK,
                        ),
                      ),
                      Text(
                        '0',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.blackKMK,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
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
                        'Unplanned STT Transfer Delay',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.blackKMK,
                        ),
                      ),
                      Text(
                        '0',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.blackKMK,
                        ),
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

  Widget _buildIssueAndResolutionDialog(BuildContext context) {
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
                        '[W Nike Blazer Roam] Japan long holiday impacted to capa contraint [W Nike Air Max Moto 2k] Bottom output not meet prod. Target [AM270] Shortage material',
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
                        '1. Additional tooling proposal submitted to Nike, to accommodate the MPO. 2. Adding outside vendor for phylon (before: only KSS, and after: KSS & Kumkang) 3. Close communication with T2 to monitor and improve the schedule',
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
