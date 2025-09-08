import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:kmk/common/widgets/app_bar_widget.dart';
import 'package:kmk/common/widgets/footer_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/health_and_safety/audit_compliance/presentation/widgets/index_name_widget.dart';

class AuditCompliancePage extends StatelessWidget {
  const AuditCompliancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Audit Compliance',
          hasSwitch: false,
          hasBackButton: true,
          onBackButtonPressed: () => Navigator.pop(context),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final widthScreen = constraints.maxWidth;
          log('widthScreen: ${constraints.maxWidth}');
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  children: [
                    // CustomCardWidget(
                    //   title: 'K1',
                    //   color: AppColors.greenKMK,
                    //   children: [
                    //     AuditCompliaceWidget(),
                    //     SelfAssessmentAndMajorFindingsWidget(
                    //       selfAssesmentResult: 15,
                    //       selfAssesmentTarget: 15,
                    //       selfAssesmentAchivement: '100%',
                    //       majorFindingResult: 0,
                    //       majorFindingTarget: 19,
                    //     ),
                    //   ],
                    // ),
                    // SizedBox(height: 20),
                    // CustomCardWidget(
                    //   title: 'K6',
                    //   color: AppColors.redKMK,
                    //   children: [
                    //     AuditCompliaceWidget(),
                    //     SelfAssessmentAndMajorFindingsWidget(
                    //       selfAssesmentResult: 21,
                    //       selfAssesmentTarget: 21,
                    //       selfAssesmentAchivement: '100%',
                    //       majorFindingResult: 2,
                    //       majorFindingTarget: 7,
                    //     ),
                    //   ],
                    // ),
                    Container(
                      margin: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 5.h),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          width: 0.7.dg,
                          color: AppColors.borderColor,
                        ),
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
                          _buildOrgName(),
                          Padding(
                            padding: EdgeInsets.fromLTRB(
                              10.w,
                              10.h,
                              10.w,
                              15.h,
                            ),
                            child: Column(
                              spacing: 10.h,
                              children: [
                                _buildDaily(context),
                                _buildMonthly(),
                                _buildQuarterly(),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.fromLTRB(20.w, 5.h, 20.w, 5.h),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          width: 0.7.dg,
                          color: AppColors.borderColor,
                        ),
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
                            padding: EdgeInsets.fromLTRB(
                              10.w,
                              5.h,
                              10.w,
                              4.75.h,
                            ),
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  width: 0.5.h,
                                  color: AppColors.borderColor,
                                ),
                              ),
                            ),
                            child: Text(
                              'Yearly',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.blackKMK,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20.w,
                              vertical: 15.h,
                            ),
                            child: Wrap(
                              spacing: 10.w,
                              runSpacing: 15.h,
                              children: List.generate(
                                5,
                                (index) => IndexNameWidget(
                                  width: switch (widthScreen) {
                                    > 450 => 181.w,
                                    > 400 => 151.w,
                                    < 400 => 125.w,
                                    _ => 0,
                                  },
                                  indexName: 'FEM',
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 30.h),
                    const Spacer(),
                    const FooterWidget(
                      text: 'KPI Master Plan Footer Information',
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDaily(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.borderColor),
            borderRadius: BorderRadius.circular(5.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: EdgeInsets.only(left: 10.w, top: 5.h, bottom: 5.h),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      width: 0.5.h,
                      color: AppColors.borderColor,
                    ),
                  ),
                ),
                child: Text(
                  'Daily',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackKMK,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(10.w, 8.25.h, 10.w, 10.h),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  spacing: 10.w,
                  children: [
                    Text(
                      'High Risk Operation',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blackKMK,
                      ),
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            'Audit Event',
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.blackKMK,
                            ),
                            // overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 5.h),
                          Text(
                            '100%',
                            style: TextStyle(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w700,
                              color: AppColors.greenKMK,
                            ),
                          ),
                          Text(
                            '100 / 100',
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.softGreyColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () =>
                            context.pushNamed('audit-compliance-detail'),
                        child: Container(
                          color: Colors.transparent,
                          child: Column(
                            spacing: 5.h,
                            children: [
                              Text(
                                'Major Findings',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.blackKMK,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              Text(
                                '1',
                                style: TextStyle(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.redKMK,
                                ),
                              ),
                            ],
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
      ],
    );
  }

  Container _buildOrgName() {
    return Container(
      padding: EdgeInsets.fromLTRB(10.w, 4.h, 10.w, 4.h),
      decoration: BoxDecoration(
        color: AppColors.greenKMK,
        border: const Border(
          bottom: BorderSide(width: 0.5, color: AppColors.borderColor),
        ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10.r),
          topRight: Radius.circular(10.r),
        ),
      ),
      child: Text(
        'K1',
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildMonthly() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.borderColor),
            borderRadius: BorderRadius.circular(5.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: EdgeInsets.only(left: 10.w, top: 5.h, bottom: 5.h),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      width: 0.5.h,
                      color: AppColors.borderColor,
                    ),
                  ),
                ),
                child: Text(
                  'Monthly',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackKMK,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(10.w, 8.25.h, 21.w, 10.h),
                child: Wrap(
                  children: [
                    IndexNameWidget(width: 151.h, indexName: 'MESH JULY'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildQuarterly() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.borderColor),
            borderRadius: BorderRadius.circular(5.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: EdgeInsets.only(left: 10.w, top: 5.h, bottom: 5.h),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      width: 0.5.h,
                      color: AppColors.borderColor,
                    ),
                  ),
                ),
                child: Text(
                  'Quarterly',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackKMK,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(10.dg),
                child: Container(
                  padding: EdgeInsets.all(10.dg),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.borderColor),
                    borderRadius: BorderRadius.circular(5.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 8.h,
                    children: [
                      Text(
                        'COSMA',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Wrap(
                        children: [
                          IndexNameWidget(width: 151.h, indexName: 'Q3'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
