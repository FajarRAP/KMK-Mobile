import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/configs/router/app_router.dart';
import '../../../../common/utils/map_color_util.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/cost_defect_organization_entity.dart';

class TypeCardWidget extends StatefulWidget {
  const TypeCardWidget({
    super.key,
    required this.index,
    required this.organizationId,
    required this.costDefect,
    required this.threshold,
  });

  final int index;
  final String organizationId;
  final CostDefectOrganizationEntity costDefect;
  final ThresholdEntity? threshold;

  @override
  State<TypeCardWidget> createState() => _TypeCardWidgetState();
}

class _TypeCardWidgetState extends State<TypeCardWidget> {
  bool isTableAppeared = false;

  @override
  Widget build(BuildContext context) {
    final color = widget.threshold != null
        ? MapColorUtil.instance.mapColor(
            widget.costDefect.rate,
            widget.threshold!,
          )
        : context.colors.greyKMK;

    return Container(
      margin: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 10.h),
      decoration: BoxDecoration(
        color: context.colors.cardSurface,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(width: 0.7.r, color: context.colors.borderColor),
        boxShadow: BoxShadows.cardBoxShadow,
      ),
      child: GestureDetector(
        onTap: () => context.pushNamed(
          costOfDefectDetailRoute,
          queryParameters: {
            'orgId': widget.organizationId,
            'type': widget.costDefect.type,
          },
        ),
        child: Container(
          color: Colors.transparent,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Org id
              widget.index == 0
                  ? Container(
                      padding: EdgeInsets.fromLTRB(10.w, 4.h, 10.w, 4.h),
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10.r),
                          topRight: Radius.circular(10.r),
                        ),
                        border: Border(
                          bottom: BorderSide(
                            width: 0.5.h,
                            color: context.colors.borderColor,
                          ),
                        ),
                      ),
                      child: Text(
                        widget.organizationId,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
              // Type name
              Container(
                padding: EdgeInsets.fromLTRB(10.w, 4.h, 10.w, 4.h),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      width: 0.5.h,
                      color: context.colors.borderColor,
                    ),
                  ),
                ),
                child: Text(
                  widget.costDefect.type == 'concp'
                      ? 'CoNCP'
                      : widget.costDefect.type == 'hfpapassrate'
                      ? 'HFPA Pass Rate'
                      : widget.costDefect.type == 'qcdataaccuracy'
                      ? 'QC Data Accuracy'
                      : widget.costDefect.type,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: context.colors.blackKMK,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(15.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    widget.index == 0
                        ? Row(
                            spacing: 35.h,
                            children: [
                              // Actual target
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                spacing: 10.h,
                                children: [
                                  Text(
                                    'Actual Target',
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      color: context.colors.blackKMK,
                                    ),
                                  ),
                                  Text.rich(
                                    TextSpan(
                                      text: widget.costDefect.actual,
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                        color: color,
                                      ),
                                      children: [
                                        TextSpan(
                                          text: ' / ',
                                          style: TextStyle(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w600,
                                            color: context.colors.blackKMK,
                                          ),
                                        ),
                                        TextSpan(
                                          text: widget.costDefect.target,
                                          style: TextStyle(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w400,
                                            color: context.colors.blackKMK,
                                          ),
                                        ),
                                        TextSpan(
                                          text: ' \$ Pair',
                                          style: TextStyle(
                                            fontSize: 10.sp,
                                            fontWeight: FontWeight.w400,
                                            color: context.colors.blackKMK,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              // CoPQ,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                spacing: 10.h,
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
                                    '\$ ${widget.costDefect.copq.toThousandSeparator}',
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      color: context.colors.blackKMK,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              // Rate,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                spacing: 15.h,
                                children: [
                                  Text(
                                    'Rate',
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                      color: context.colors.blackKMK,
                                    ),
                                  ),
                                  Text(
                                    widget.costDefect.rate,
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w600,
                                      color: context.colors.blackKMK,
                                    ),
                                  ),
                                ],
                              ),
                              // Actual target,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                spacing: 5.h,
                                children: [
                                  Text(
                                    widget.costDefect.type == 'hfpapassrate'
                                        ? 'HFPA A Grade / Total HFPA'
                                        : widget.costDefect.type ==
                                              'qcdataaccuracy'
                                        ? 'QC Data Accuracy Actual / Target'
                                        : '',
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
                                                widget.costDefect.rate == '-' ||
                                                    widget.costDefect.rate ==
                                                        'N/A'
                                                ? 0.0
                                                : double.parse(
                                                        widget.costDefect.rate
                                                            .replaceAll(
                                                              '%',
                                                              '',
                                                            ),
                                                      ) /
                                                      100,
                                          ),
                                          duration: const Duration(
                                            milliseconds: 800,
                                          ),
                                          curve: Curves.easeOut,
                                          builder: (context, value, child) {
                                            return LinearProgressIndicator(
                                              backgroundColor: context
                                                  .colors
                                                  .linearProgressBgColor,
                                              minHeight: 14.h,
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              value: value,
                                              valueColor:
                                                  AlwaysStoppedAnimation(color),
                                            );
                                          },
                                        ),
                                      ),
                                      Text(
                                        '\$${widget.costDefect.actual} / \$${widget.costDefect.target}',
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
                          ),
                    // Details table,
                    if (isTableAppeared) ...[
                      SizedBox(height: 15.h),
                      _buildDetailsTable(),
                    ],
                    // Button details
                    if (widget.costDefect.details.isNotEmpty) ...[
                      SizedBox(height: 20.h),
                      SizedBox(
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
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailsTable() {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: context.colors.borderColor, width: 0.7),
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
                const Expanded(flex: 2, child: SizedBox()),
                Expanded(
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
                  child: Padding(
                    padding: EdgeInsets.only(top: 5.h, right: 3.w, bottom: 5.h),
                    child: Text(
                      'Prs',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: context.colors.blackKMK,
                      ),
                      textAlign: TextAlign.end,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Rows
          ...List.generate(widget.costDefect.details.length, (index) {
            final detail = widget.costDefect.details[index];
            return detail.type != 'Total'
                ? Container(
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
                          flex: 2,
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 5.r),
                            child: Text(
                              detail.type,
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
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 5.r),
                            child: Text(
                              '\$${detail.concp}',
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
                          child: Container(
                            padding: EdgeInsets.only(
                              top: 5.h,
                              right: 3.w,
                              bottom: 5.h,
                            ),
                            child: Text(
                              detail.pairs.toThousandSeparator,
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: context.colors.blackKMK,
                                fontWeight: FontWeight.w400,
                              ),
                              textAlign: TextAlign.end,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : Container(
                    color: context.colors.greyD0D0DB,
                    padding: EdgeInsets.only(left: 5.w, right: 3.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 5.r),
                            child: Text(
                              detail.type,
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: context.colors.blackKMK,
                                fontWeight: FontWeight.w600,
                              ),
                              textAlign: TextAlign.start,
                            ),
                          ),
                        ),
                        SizedBox(width: 102.w),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              top: 5.h,
                              right: 20.w,
                              bottom: 5.h,
                            ),
                            child: Text(
                              '\$${detail.concp}',
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: context.colors.blackKMK,
                                fontWeight: FontWeight.w600,
                              ),
                              textAlign: TextAlign.start,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 5.r),
                            child: Text(
                              detail.pairs.toThousandSeparator,
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: context.colors.blackKMK,
                                fontWeight: FontWeight.w600,
                              ),
                              textAlign: TextAlign.end,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
          }),
          // Total
        ],
      ),
    );
  }
}
