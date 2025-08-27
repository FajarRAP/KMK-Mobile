import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/configs/theme/app_colors.dart';

class BuildingDetailCardWidget extends StatefulWidget {
  final String typeName, buildingName, copq, concp, plan, target;
  final Color color;
  final List<dynamic> lines;

  const BuildingDetailCardWidget({
    super.key,
    required this.typeName,
    required this.buildingName,
    required this.copq,
    required this.concp,
    required this.plan,
    required this.target,
    required this.color,
    required this.lines,
  });

  @override
  State<BuildingDetailCardWidget> createState() =>
      _BuildingDetailCardWidgetState();
}

class _BuildingDetailCardWidgetState extends State<BuildingDetailCardWidget> {
  bool isTableAppeared = false;

  @override
  Widget build(BuildContext context) {
    log('typeName: ${widget.typeName}');
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(width: 0.7.r, color: AppColors.borderColor),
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
          _buildBuildingName(),
          Padding(
            padding: EdgeInsets.fromLTRB(15.w, 10.h, 15.w, 15.h),
            child: switch (widget.typeName) {
              'CoNCP' => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildCopq(),
                  SizedBox(height: 10.h),
                  _buildConcp(),
                  SizedBox(height: 15.h),
                  if (isTableAppeared) _buildConcpDetailsTable(),
                  _buildViewDetailsButton(),
                ],
              ),
              'HFPA Pass Rate' => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildAchievement(),
                  SizedBox(height: 10.h),
                  _buildAGrade(),
                  SizedBox(height: 15.h),
                  if (isTableAppeared) _buildHfpaDetailsTable(),
                  _buildViewDetailsButton(),
                ],
              ),
              'QC Data Accuracy' => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildGapVsTarget(),
                  SizedBox(height: 10.h),
                  _buildQcDataAccuracy(),
                  SizedBox(height: 15.h),
                  if (isTableAppeared) _buildQcDetailsTable(),
                  _buildViewDetailsButton(),
                ],
              ),
              _ => const SizedBox(),
            },
          ),
        ],
      ),
    );
  }

  Container _buildBuildingName() {
    return Container(
      padding: EdgeInsets.fromLTRB(10.w, 4.h, 10.w, 4.h),
      decoration: BoxDecoration(
        color: widget.color,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10.r),
          topRight: Radius.circular(10.r),
        ),
        border: Border(
          bottom: BorderSide(width: 0.5.h, color: AppColors.borderColor),
        ),
      ),
      child: Text(
        widget.buildingName,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }

  // CoNCP
  Row _buildCopq() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'CoPQ',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.blackKMK,
          ),
        ),
        Text(
          '\$${widget.copq}',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: widget.color,
          ),
        ),
      ],
    );
  }

  Row _buildConcp() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'CoNCP',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.blackKMK,
          ),
        ),
        Column(
          spacing: 5.h,
          children: [
            Text(
              'CoNCP Plant / Target',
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
                  width: 205.w,
                  child: LinearProgressIndicator(
                    backgroundColor: AppColors.linearProgressBgColor,
                    minHeight: 14.h,
                    borderRadius: BorderRadius.circular(20),
                    value: 0.4,
                    valueColor: AlwaysStoppedAnimation(widget.color),
                  ),
                ),
                Text(
                  '\$${widget.plan}/ \$${widget.target}',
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
      ],
    );
  }

  Widget _buildConcpDetailsTable() {
    return Container(
      margin: EdgeInsets.only(top: 12.h, bottom: 20.h),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.borderColor, width: 0.7.w),
        ),
      ),
      child: Column(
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
                  flex: 6,
                  child: Text(
                    'Line',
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
                    'CoNCP',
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
                  child: Padding(
                    padding: EdgeInsets.only(top: 5.h, right: 3.w, bottom: 5.h),
                    child: Text(
                      'CoPQ',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blackKMK,
                      ),
                      textAlign: TextAlign.start,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Rows
          ...List.generate(
            4,
            (index) => Container(
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(width: 0.5, color: AppColors.borderColor),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 6,
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 5.r),
                      child: Text(
                        'D1 LINE F1 A',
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
                      padding: EdgeInsets.symmetric(vertical: 5.r),
                      child: Text(
                        '\$0.0011',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: widget.color,
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Container(
                      padding: EdgeInsets.only(
                        top: 5.h,
                        right: 3.w,
                        bottom: 5.h,
                      ),
                      child: Text(
                        '\$48',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.blackKMK,
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // HFPA Pass Rate
  Row _buildAchievement() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Achievement',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.blackKMK,
          ),
        ),
        Text(
          '99%',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: widget.color,
          ),
        ),
      ],
    );
  }

  Row _buildAGrade() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'A-Grade',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.blackKMK,
          ),
        ),
        Column(
          spacing: 5.h,
          children: [
            Text(
              'A-Grade / Rework',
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
                  width: 205.w,
                  child: LinearProgressIndicator(
                    backgroundColor: AppColors.linearProgressBgColor,
                    minHeight: 14.h,
                    borderRadius: BorderRadius.circular(20),
                    value: 0.4,
                    valueColor: AlwaysStoppedAnimation(widget.color),
                  ),
                ),
                Text(
                  '\$${widget.plan}/ \$${widget.target}',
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
      ],
    );
  }

  Widget _buildHfpaDetailsTable() {
    return Container(
      margin: EdgeInsets.only(top: 12.h, bottom: 20.h),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.borderColor, width: 0.7.w),
        ),
      ),
      child: Column(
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
                  flex: 6,
                  child: Text(
                    'Line',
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
                    'A-Grade',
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
                  child: Padding(
                    padding: EdgeInsets.only(top: 5.h, right: 3.w, bottom: 5.h),
                    child: Text(
                      'Rework',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blackKMK,
                      ),
                      textAlign: TextAlign.start,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Rows
          ...List.generate(
            4,
            (index) => Container(
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(width: 0.5, color: AppColors.borderColor),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 6,
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 5.r),
                      child: Text(
                        'D1 LINE F1 A',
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
                      padding: EdgeInsets.symmetric(vertical: 5.r),
                      child: Text(
                        '4956',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: widget.color,
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Container(
                      padding: EdgeInsets.only(
                        top: 5.h,
                        right: 3.w,
                        bottom: 5.h,
                      ),
                      child: Text(
                        '48',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.blackKMK,
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // QC Data Accuracy
  Row _buildGapVsTarget() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Gap Vs. Target',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.blackKMK,
          ),
        ),
        Text(
          '-79%',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: widget.color,
          ),
        ),
      ],
    );
  }

  Row _buildQcDataAccuracy() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 20.w,
      children: [
        Text(
          'QC Data Accuracy',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.blackKMK,
          ),
        ),
        Expanded(
          child: Column(
            spacing: 5.h,
            children: [
              Text(
                'QC Data Accuracy / Target',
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
                    width: 205.w,
                    child: LinearProgressIndicator(
                      backgroundColor: AppColors.linearProgressBgColor,
                      minHeight: 14.h,
                      borderRadius: BorderRadius.circular(20),
                      value: 0.4,
                      valueColor: AlwaysStoppedAnimation(widget.color),
                    ),
                  ),
                  Text(
                    '\$${widget.plan}/ \$${widget.target}',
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
        ),
      ],
    );
  }

  Widget _buildQcDetailsTable() {
    return Container(
      margin: EdgeInsets.only(top: 12.h, bottom: 20.h),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.borderColor, width: 0.7.w),
        ),
      ),
      child: Column(
        children: [
          // Header
          Container(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  flex: 7,
                  child: Padding(
                    padding: EdgeInsets.only(top: 5.h, right: 3.w, bottom: 5.h),
                    child: Text(
                      'Line',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blackKMK,
                      ),
                      textAlign: TextAlign.start,
                    ),
                  ),
                ),
                Expanded(
                  flex: 5,
                  child: Padding(
                    padding: EdgeInsets.only(top: 5.h, right: 3.w, bottom: 5.h),
                    child: Text(
                      'QC Data Accuracy',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blackKMK,
                      ),
                      textAlign: TextAlign.start,
                    ),
                  ),
                ),
                Expanded(
                  flex: 4,
                  child: Padding(
                    padding: EdgeInsets.only(top: 5.h, right: 3.w, bottom: 5.h),
                    child: Text(
                      'Gap Vs. Target',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blackKMK,
                      ),
                      textAlign: TextAlign.start,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Rows
          ...List.generate(
            4,
            (index) => Container(
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(width: 0.5, color: AppColors.borderColor),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 7,
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 5.r),
                      child: Text(
                        'D1 LINE F1 A',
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
                      padding: EdgeInsets.symmetric(vertical: 5.r),
                      child: Text(
                        '-2.51',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: widget.color,
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 4,
                    child: Container(
                      padding: EdgeInsets.only(
                        top: 5.h,
                        right: 3.w,
                        bottom: 5.h,
                      ),
                      child: Text(
                        '-17.5%',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.blackKMK,
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  SizedBox _buildViewDetailsButton() {
    return SizedBox(
      height: 32.h,
      child: OutlinedButton(
        onPressed: () {
          setState(() {
            isTableAppeared = !isTableAppeared;
          });
        },
        style: OutlinedButton.styleFrom(
          overlayColor: AppColors.borderColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(8.r),
          ),
          side: BorderSide(color: AppColors.primaryIdeasBlue, width: 0.7.w),
        ),
        child: Text(
          isTableAppeared ? 'Hide' : 'View Details',
          style: TextStyle(
            color: AppColors.primaryIdeasBlue,
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.02,
          ),
        ),
      ),
    );
  }
}
