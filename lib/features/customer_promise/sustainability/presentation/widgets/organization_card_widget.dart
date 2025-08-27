import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/configs/theme/app_colors.dart';
import 'group_card_widget.dart';

class OrganizationCardWidget extends StatefulWidget {
  const OrganizationCardWidget({super.key});

  @override
  State<OrganizationCardWidget> createState() => _OrganizationCardWidgetState();
}

class _OrganizationCardWidgetState extends State<OrganizationCardWidget> {
  bool isGroupsAppeared = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Org id
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.r, vertical: 4.h),
            decoration: BoxDecoration(
              color: AppColors.redKMK,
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
          ),
          Padding(
            padding: EdgeInsets.all(10.dg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Sustainability rate
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 17.h,
                  children: [
                    Text(
                      'Sustainability Rate',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.blackKMK,
                      ),
                    ),
                    Row(
                      spacing: 17.w,
                      children: [
                        Text(
                          '72.38%',
                          style: TextStyle(
                            fontSize: 30.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.redKMK,
                          ),
                        ),
                        Expanded(
                          child: LinearProgressIndicator(
                            backgroundColor: AppColors.linearProgressBgColor,
                            minHeight: 14.h,
                            borderRadius: BorderRadius.circular(20),
                            value: 0.5,
                            valueColor: const AlwaysStoppedAnimation(
                              AppColors.redKMK,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                // Bucket
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: AppColors.borderColor),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 10.w, top: 10.h),
                        child: Text(
                          'Health & Safety Improvement',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.blackKMK,
                          ),
                        ),
                      ),
                      SizedBox(height: 17.h),
                      Padding(
                        padding: EdgeInsets.only(left: 20.w, right: 10.w),
                        child: Row(
                          spacing: 10.w,
                          children: [
                            Text(
                              '40.00%',
                              style: TextStyle(
                                fontSize: 30.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.redKMK,
                              ),
                            ),
                            Expanded(
                              child: LinearProgressIndicator(
                                backgroundColor:
                                    AppColors.linearProgressBgColor,
                                minHeight: 14.h,
                                borderRadius: BorderRadius.circular(20),
                                value: 0.5,
                                valueColor: const AlwaysStoppedAnimation(
                                  AppColors.redKMK,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 27.h),
                      if (isGroupsAppeared)
                        // Groups
                        ...List.generate(4, (index) => const GroupCardWidget()),
                    ],
                  ),
                ),
                if (!isGroupsAppeared) ...[
                  SizedBox(height: 10.h),
                  // Button view details
                  SizedBox(
                    height: 32.h,
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          isGroupsAppeared = !isGroupsAppeared;
                        });
                      },
                      style: OutlinedButton.styleFrom(
                        overlayColor: AppColors.borderColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(8.r),
                        ),
                        side: BorderSide(
                          color: AppColors.primaryIdeasBlue,
                          width: 0.7.w,
                        ),
                      ),
                      child: Text(
                        'View Details',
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
              ],
            ),
          ),
        ],
      ),
    );
  }
}
