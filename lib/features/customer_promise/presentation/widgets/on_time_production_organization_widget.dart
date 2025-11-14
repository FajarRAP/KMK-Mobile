import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../common/utils/map_color_util.dart';
import '../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../domain/entities/on_time_production_entity.dart';
import 'status_widget.dart';

class OnTimeProductionOrganizationWidget extends StatelessWidget {
  const OnTimeProductionOrganizationWidget({
    super.key,
    required this.organizationId,
    required this.fotp,
    required this.overtime,
    required this.fotpThreshold,
  });

  final String organizationId;
  final OnTimeProductionEntity fotp;
  final OnTimeProductionEntity overtime;
  final ThresholdEntity fotpThreshold;

  @override
  Widget build(BuildContext context) {
    final fotpColor = MapColorUtil.instance.mapColor(fotp.rate, fotpThreshold);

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
              color: context.colors.cardSurface,
              border: Border.all(
                color: context.colors.borderColor,
                width: 0.7.dg,
              ),
              borderRadius: BorderRadius.circular(10.r),
              boxShadow: BoxShadows.cardBoxShadow,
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
                    organizationId,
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
                                  color: context.colors.resultTextColor,
                                ),
                              ),
                              Text(
                                fotp.rate,
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w600,
                                  color: context.colors.resultTextColor,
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
                                  color: context.colors.resultTextColor,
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
                                        color: context.colors.resultTextColor,
                                        fontSize: 18.sp,
                                      ),
                                    ),
                                    TextSpan(
                                      text:
                                          '\$${overtime.plan.toThousandSeparator}',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w400,
                                        color: context.colors.softGreyColor,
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
                                : 'On Budget',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: overtime.result.toDouble >
                                      overtime.plan.toDouble
                                  ? context.colors.redKMK
                                  : context.colors.greenKMK,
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
                              color: context.colors.blackKMK,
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
                                          context.colors.linearProgressBgColor,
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
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: context.colors.borderColor,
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
                                        color: context.colors.blackKMK,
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
                                        color: context.colors.blackKMK,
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
                                        color: context.colors.blackKMK,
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
                                        color: context.colors.blackKMK,
                                      ),
                                      textAlign: TextAlign.start,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (fotp.issues.isEmpty)
                              Container(
                                padding: EdgeInsets.symmetric(vertical: 5.h),
                                decoration: BoxDecoration(
                                  border: Border(
                                    top: BorderSide(
                                      width: 0.5,
                                      color: context.colors.borderColor,
                                    ),
                                  ),
                                ),
                                child: Text(
                                  'Data Detail Issue Not Found',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: context.colors.blackKMK,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              )
                            else
                              ...List.generate(
                                fotp.issues.length,
                                (index) {
                                  final issue = fotp.issues[index];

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
                                          flex: 3,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 8,
                                            ),
                                            child: Text(
                                              issue.rate,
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
                                          flex: 3,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 8,
                                            ),
                                            child: Text(
                                              issue.pairs.toThousandSeparator,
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
                                                  color:
                                                      context.colors.greenKMK,
                                                  fontWeight: FontWeight.w500,
                                                  decoration:
                                                      TextDecoration.underline,
                                                  decorationColor:
                                                      context.colors.greenKMK,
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
              color: context.colors.cardSurface,
              border: Border.all(
                color: context.colors.borderColor,
                width: 0.7.dg,
              ),
              borderRadius: BorderRadius.circular(10.r),
              boxShadow: BoxShadows.cardBoxShadow,
            ),
            child: fotp.details.isEmpty
                ? Container(
                    padding: EdgeInsets.symmetric(vertical: 5.h),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          width: 0.5,
                          color: context.colors.borderColor,
                        ),
                      ),
                    ),
                    child: Text(
                      'Data Detail Issue Not Found',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: context.colors.blackKMK,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  )
                : Column(
                    spacing: 10.h,
                    children: List.generate(
                      fotp.details.length,
                      (index) {
                        final detail = fotp.details[index];

                        return Container(
                          padding: EdgeInsets.only(bottom: 10.h),
                          decoration: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                width: 0.5,
                                color: context.colors.borderColor,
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
                                  color: detail.result.toDouble > 0
                                      ? context.colors.redKMK
                                      : context.colors.blackKMK,
                                  fontWeight: detail.result.toDouble > 0
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                ),
                              ),
                              Text(
                                detail.result.toThousandSeparator,
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: detail.result.toDouble > 0
                                      ? context.colors.redKMK
                                      : context.colors.blackKMK,
                                  fontWeight: detail.result.toDouble > 0
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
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
              color: context.colors.cardColor,
              border: Border.all(color: context.colors.borderColor, width: 0.7),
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
                          color: context.colors.greenKMK,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 5.h),
                      Text(
                        issueDesc,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: context.colors.blackKMK,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        'Resolution:',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: context.colors.greenKMK,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 5.h),
                      Text(
                        resolution,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: context.colors.blackKMK,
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
