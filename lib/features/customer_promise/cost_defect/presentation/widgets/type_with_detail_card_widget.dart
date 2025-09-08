import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/configs/theme/app_colors.dart';

class TypeWithDetailCardWidget extends StatefulWidget {
  final String orgId, typeName, actual, target, copq;
  final List<dynamic> details;

  const TypeWithDetailCardWidget({
    super.key,
    required this.orgId,
    required this.typeName,
    required this.actual,
    required this.target,
    required this.copq,
    required this.details,
  });

  @override
  State<TypeWithDetailCardWidget> createState() =>
      _TypeWithDetailCardWidgetState();
}

class _TypeWithDetailCardWidgetState extends State<TypeWithDetailCardWidget> {
  bool isTableAppeared = false;

  @override
  Widget build(BuildContext context) {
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
          // Org id
          Container(
            padding: EdgeInsets.fromLTRB(10.w, 4.h, 10.w, 4.h),
            decoration: BoxDecoration(
              color: AppColors.redKMK,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.r),
                topRight: Radius.circular(10.r),
              ),
              border: Border(
                bottom: BorderSide(width: 0.5.h, color: AppColors.borderColor),
              ),
            ),
            child: Text(
              widget.orgId,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          GestureDetector(
            onTap: () => context.pushNamed(
              'cost-of-defect-detail',
              queryParameters: {'typeName': widget.typeName},
            ),
            child: Container(
              color: Colors.transparent,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Type name
                  Container(
                    padding: EdgeInsets.fromLTRB(10.w, 4.h, 10.w, 4.h),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          width: 0.5.h,
                          color: AppColors.borderColor,
                        ),
                      ),
                    ),
                    child: Text(
                      widget.typeName,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.blackKMK,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(15.r),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: 20.h,
                      children: [
                        Row(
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
                                    color: AppColors.blackKMK,
                                  ),
                                ),
                                Text.rich(
                                  TextSpan(
                                    text: widget.actual,
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.redKMK,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: ' / ',
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.blackKMK,
                                        ),
                                      ),
                                      TextSpan(
                                        text: widget.target,
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.blackKMK,
                                        ),
                                      ),
                                      TextSpan(
                                        text: ' \$ Pair',
                                        style: TextStyle(
                                          fontSize: 10.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.blackKMK,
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
                                    color: AppColors.blackKMK,
                                  ),
                                ),
                                Text(
                                  '\$ ${widget.copq}',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.blackColor,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        // Details table,
                        if (isTableAppeared) _buildDetailsTable(),
                        // Button details
                        SizedBox(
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
                                borderRadius: BorderRadiusGeometry.circular(
                                  8.r,
                                ),
                              ),
                              side: BorderSide(
                                color: AppColors.primaryIdeasBlue,
                                width: 0.7.w,
                              ),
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
                        ),
                      ],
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

  Widget _buildDetailsTable() {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.borderColor, width: 0.7),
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
                      color: AppColors.blackKMK,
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
                        color: AppColors.blackKMK,
                      ),
                      textAlign: TextAlign.end,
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
                    flex: 2,
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 5.r),
                      child: Text(
                        'FG Rework',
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
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 5.r),
                      child: Text(
                        '\$0.0007',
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
                    child: Container(
                      padding: EdgeInsets.only(
                        top: 5.h,
                        right: 3.w,
                        bottom: 5.h,
                      ),
                      child: Text(
                        '129.0',
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.blackKMK,
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.end,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Total
          Container(
            color: AppColors.greyD0D0DB,
            padding: EdgeInsets.only(left: 5.w, right: 3.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 5.r),
                    child: Text(
                      'Total',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.blackKMK,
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
                      '\$0.0007',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.blackKMK,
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
                      '129.0',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.blackKMK,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.end,
                    ),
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
