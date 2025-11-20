import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../common/utils/map_color_util.dart';
import '../../../../../common/utils/number_util.dart';
import '../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/cost_defect_details_detail_entity.dart';
import '../../domain/entities/cost_defect_qc_accuracy_detail_entity.dart';
import '../../domain/entities/cost_defect_qc_detection_detail_entity.dart';

class BuildingDetailCardWidget extends StatefulWidget {
  const BuildingDetailCardWidget({
    super.key,
    required this.typeName,
    required this.buildingId,
    required this.building,
    required this.threshold,
  });

  final String typeName, buildingId;
  final dynamic building;
  final ThresholdEntity threshold;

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
      margin: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 10.h),
      decoration: BoxDecoration(
        color: context.colors.cardSurface,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(width: 0.7.r, color: context.colors.borderColor),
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
          switch (widget.typeName) {
            'concp' => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildDetailBuildingId(),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 15.w,
                    vertical: 10.h,
                  ),
                  child: Column(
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
                ),
              ],
            ),
            'hfpapassrate' => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHfpaPassRateBuildingId(),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 15.w,
                    vertical: 10.h,
                  ),
                  child: Column(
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
                ),
              ],
            ),
            'qcdataaccuracy' => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildQcDataAccuracyBuildingId(),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 15.w,
                    vertical: 10.h,
                  ),
                  child: Column(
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
                ),
              ],
            ),
            _ => const SizedBox(),
          },
        ],
      ),
    );
  }

  // Concp
  Container _buildDetailBuildingId() {
    final building = widget.building as CostDefectDetailsDetailEntity;
    final buildingRate =
        (building.concp.toDouble / building.target.toDouble) * 100;
    final headerColor = MapColorUtil.instance.mapColor(
      buildingRate.toString(),
      widget.threshold,
    );

    return Container(
      padding: EdgeInsets.fromLTRB(10.w, 4.h, 10.w, 4.h),
      decoration: BoxDecoration(
        color: headerColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10.r),
          topRight: Radius.circular(10.r),
        ),
        border: Border(
          bottom: BorderSide(width: 0.5.h, color: context.colors.borderColor),
        ),
      ),
      child: Text(
        widget.buildingId,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }

  Row _buildCopq() {
    final building = widget.building as CostDefectDetailsDetailEntity;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'CoPQ',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: context.colors.blackKMK,
          ),
        ),
        Text(
          '\$${NumberUtil.formatWithThousandsAndDecimal(building.copq)}',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: context.colors.blackKMK,
          ),
        ),
      ],
    );
  }

  Row _buildConcp() {
    final building = widget.building as CostDefectDetailsDetailEntity;
    final buildingRate =
        (building.concp.toDouble / building.target.toDouble) * 100;
    final progressBarColor = MapColorUtil.instance.mapColor(
      buildingRate.toString(),
      widget.threshold,
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'CoNCP',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: context.colors.blackKMK,
          ),
        ),
        Column(
          spacing: 5.h,
          children: [
            Text(
              'CoNCP Plant / Target',
              style: TextStyle(
                fontSize: 12.sp,
                color: context.colors.blackKMK,
                fontWeight: FontWeight.w400,
              ),
            ),
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 205.w,
                  child: TweenAnimationBuilder<double>(
                    tween: Tween<double>(
                      begin: 0.0,
                      end:
                          double.parse(building.concp) /
                          double.parse(building.target),
                    ),
                    duration: const Duration(milliseconds: 800),
                    curve: Curves.easeOut,
                    builder: (context, value, child) {
                      return LinearProgressIndicator(
                        backgroundColor: context.colors.linearProgressBgColor,
                        minHeight: 14.h,
                        borderRadius: BorderRadius.circular(20),
                        value: value,
                        valueColor: AlwaysStoppedAnimation(progressBarColor),
                      );
                    },
                  ),
                ),
                Text(
                  '\$${building.concp} / \$${building.target}',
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
    final building = widget.building as CostDefectDetailsDetailEntity;

    return Container(
      margin: EdgeInsets.only(top: 12.h, bottom: 20.h),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: context.colors.borderColor, width: 0.7.w),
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
                      color: context.colors.blackKMK,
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
                      color: context.colors.blackKMK,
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
                        color: context.colors.blackKMK,
                      ),
                      textAlign: TextAlign.start,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Rows
          ...List.generate(building.lines.length, (index) {
            final line = building.lines[index];
            final lineRate =
                ((line.concp.toDouble / building.target.toDouble) * 100);
            log('lineRate: $lineRate');
            final lineColor = MapColorUtil.instance.mapColor(
              lineRate.toString(),
              widget.threshold,
            );

            return Container(
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    width: 0.5,
                    color: context.colors.borderColor,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 6,
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 5.r),
                      child: Text(
                        line.line,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: context.colors.blackKMK,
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
                        '\$${line.concp}',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: lineColor == context.colors.greyKMK
                              ? context.colors.greenKMK
                              : lineColor,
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
                        '\$${line.copq.toThousandSeparator}',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: context.colors.blackKMK,
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // HFPA Pass Rate
  Container _buildHfpaPassRateBuildingId() {
    final building = widget.building as CostDefectQcDetectionDetailEntity;
    final color = MapColorUtil.instance.mapColor(
      building.achievement,
      widget.threshold,
    );
    return Container(
      padding: EdgeInsets.fromLTRB(10.w, 4.h, 10.w, 4.h),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10.r),
          topRight: Radius.circular(10.r),
        ),
        border: Border(
          bottom: BorderSide(width: 0.5.h, color: context.colors.borderColor),
        ),
      ),
      child: Text(
        widget.buildingId,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }

  Row _buildAchievement() {
    final building = widget.building as CostDefectQcDetectionDetailEntity;
    final color = MapColorUtil.instance.mapColor(
      building.achievement,
      widget.threshold,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Achievement',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: context.colors.blackKMK,
          ),
        ),
        Text(
          '99%',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
    );
  }

  Row _buildAGrade() {
    final building = widget.building as CostDefectQcDetectionDetailEntity;
    final color = MapColorUtil.instance.mapColor(
      building.achievement,
      widget.threshold,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'A-Grade',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: context.colors.blackKMK,
          ),
        ),
        Column(
          spacing: 5.h,
          children: [
            Text(
              'A-Grade / Rework',
              style: TextStyle(
                fontSize: 12.sp,
                color: context.colors.blackKMK,
                fontWeight: FontWeight.w400,
              ),
            ),
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 205.w,
                  child: TweenAnimationBuilder<double>(
                    tween: Tween<double>(
                      begin: 0.0,
                      end:
                          building.achievement == '-' ||
                              building.achievement == 'N/A' ||
                              building.rework == '0' ||
                              building.rework == '.00'
                          ? 0.0
                          : double.parse(building.aGrade) /
                                double.parse(building.rework) /
                                100,
                    ),
                    duration: const Duration(milliseconds: 800),
                    curve: Curves.easeOut,
                    builder: (context, value, child) {
                      return LinearProgressIndicator(
                        backgroundColor: context.colors.linearProgressBgColor,
                        minHeight: 14.h,
                        borderRadius: BorderRadius.circular(20),
                        value: value,
                        valueColor: AlwaysStoppedAnimation(color),
                      );
                    },
                  ),
                ),
                Text(
                  '${building.aGrade.toThousandSeparator} / ${building.rework.toThousandSeparator}',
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
    final building = widget.building as CostDefectQcDetectionDetailEntity;
    return Container(
      margin: EdgeInsets.only(top: 12.h, bottom: 20.h),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: context.colors.borderColor, width: 0.7.w),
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
                      color: context.colors.blackKMK,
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
                      color: context.colors.blackKMK,
                    ),
                    textAlign: TextAlign.start,
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    'Rework',
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: context.colors.blackKMK,
                    ),
                    textAlign: TextAlign.start,
                  ),
                ),
              ],
            ),
          ),
          // Rows
          ...List.generate(building.lines.length, (index) {
            final line = building.lines[index];
            final aGradeColor = MapColorUtil.instance.mapColor(
              line.achievement,
              widget.threshold,
            );
            return Container(
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    width: 0.5,
                    color: context.colors.borderColor,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 6,
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 5.r),
                      child: Text(
                        line.line,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: context.colors.blackKMK,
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
                        line.aGrade.toThousandSeparator,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: aGradeColor,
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
                        line.rework.toThousandSeparator,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: context.colors.blackKMK,
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // QC Data Accuracy
  Container _buildQcDataAccuracyBuildingId() {
    final building = widget.building as CostDefectQcAccuracyDetailEntity;
    final color = MapColorUtil.instance.mapColor(
      building.achievement,
      widget.threshold,
    );
    return Container(
      padding: EdgeInsets.fromLTRB(10.w, 4.h, 10.w, 4.h),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10.r),
          topRight: Radius.circular(10.r),
        ),
        border: Border(
          bottom: BorderSide(width: 0.5.h, color: context.colors.borderColor),
        ),
      ),
      child: Text(
        widget.buildingId,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }

  Row _buildGapVsTarget() {
    final building = widget.building as CostDefectQcAccuracyDetailEntity;
    final color = MapColorUtil.instance.mapColor(
      building.achievement,
      widget.threshold,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Gap Vs. Target',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: context.colors.blackKMK,
          ),
        ),
        Text(
          building.achievement,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
    );
  }

  Row _buildQcDataAccuracy() {
    final building = widget.building as CostDefectQcAccuracyDetailEntity;
    final color = MapColorUtil.instance.mapColor(
      building.achievement,
      widget.threshold,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 20.w,
      children: [
        Text(
          'QC Data Accuracy',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: context.colors.blackKMK,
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
                  color: context.colors.blackKMK,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 205.w,
                    child: TweenAnimationBuilder<double>(
                      tween: Tween<double>(
                        begin: 0.0,
                        end:
                            building.achievement == '-' ||
                                building.achievement == 'N/A'
                            ? 0.0
                            : double.parse(
                                    building.accuracy.replaceAll('%', ''),
                                  ) /
                                  double.parse(
                                    building.target.replaceAll('%', ''),
                                  ),
                      ),
                      duration: const Duration(milliseconds: 800),
                      curve: Curves.easeOut,
                      builder: (context, value, child) {
                        return LinearProgressIndicator(
                          backgroundColor: context.colors.linearProgressBgColor,
                          minHeight: 14.h,
                          borderRadius: BorderRadius.circular(20),
                          value: value,
                          valueColor: AlwaysStoppedAnimation(color),
                        );
                      },
                    ),
                  ),
                  Text(
                    '${building.accuracy} / ${building.target}',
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
    final building = widget.building as CostDefectQcAccuracyDetailEntity;
    log('building: $building');
    return Container(
      margin: EdgeInsets.only(top: 12.h, bottom: 20.h),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: context.colors.borderColor, width: 0.7.w),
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
                        color: context.colors.blackKMK,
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
                        color: context.colors.blackKMK,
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
                        color: context.colors.blackKMK,
                      ),
                      textAlign: TextAlign.start,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Rows
          ...List.generate(building.lines.length, (index) {
            final line = building.lines[index];
            final qcDataAccuracyColor = MapColorUtil.instance.mapColor(
              line.achievement,
              widget.threshold,
            );

            return Container(
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    width: 0.5,
                    color: context.colors.borderColor,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 7,
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 5.r),
                      child: Text(
                        line.line,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: context.colors.blackKMK,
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
                        line.accuracy,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: qcDataAccuracyColor,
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
                        line.achievement,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: context.colors.blackKMK,
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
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
          overlayColor: context.colors.borderColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(8.r),
          ),
          side: BorderSide(
            color: context.colors.primaryIdeasBlue,
            width: 0.7.w,
          ),
        ),
        child: Text(
          isTableAppeared ? 'Hide' : 'View Details',
          style: TextStyle(
            color: context.colors.primaryIdeasBlue,
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.02,
          ),
        ),
      ),
    );
  }
}
