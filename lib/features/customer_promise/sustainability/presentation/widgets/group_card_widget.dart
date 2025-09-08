import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kmk/common/utils/number_util.dart';

import '../../../../../core/configs/theme/app_colors.dart';
import '../../domain/entities/by_organization/group_entity.dart';
import '../../domain/entities/by_organization/injury_illness_detail_entity.dart';
import '../../domain/entities/by_organization/ltir_detail_entity.dart';
import '../../domain/entities/by_organization/safe_machine_rate_detail_entity.dart';
import '../../domain/entities/by_organization/safety_facilitator_rate_detail_entity.dart';
import 'view_details_button_widget.dart';

class GroupCardWidget extends StatefulWidget {
  final GroupEntity group;

  const GroupCardWidget({super.key, required this.group});

  @override
  State<GroupCardWidget> createState() => _GroupCardWidgetState();
}

class _GroupCardWidgetState extends State<GroupCardWidget> {
  bool isDetailsAppeared = false;

  String rewordGroupName(String groupName) {
    switch (groupName) {
      case 'Injury Illness Rate':
        return 'Injury / Illness Rate';
      case 'Safety Facilitator Rate':
        return 'Workplace Safe Facilitator Rate';
      case 'COSMA':
        return 'COSMA Index';
      case 'Absenteeism Rate':
        return 'Absenteeism';
      case 'Gender Equity index':
        return 'Gender Equity Index';
      default:
        return groupName;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(5.w, 0, 5.w, 10.h),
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
          // Group name
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppColors.borderColor, width: 0.5.h),
              ),
            ),
            child: Text(
              rewordGroupName(widget.group.groupName),
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(10.w, 15.h, 10.w, 0.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Achievement, Actual, Target
                Padding(
                  padding: EdgeInsets.only(left: 10.w),
                  child: Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Achievement
                      SizedBox(
                        width: 135.w,
                        child: Text(
                          widget.group.achievement,
                          style: TextStyle(
                            fontSize: 30.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.blackKMK,
                          ),
                        ),
                      ),
                      // Actual
                      Expanded(
                        child: Column(
                          spacing: 8.h,
                          children: [
                            Text(
                              'Actual',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.blackKMK,
                              ),
                            ),
                            Text(
                              widget.group.actual,
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: switch (widget.group.color) {
                                  'red' => AppColors.redKMK,
                                  'yellow' => AppColors.yellowKMK,
                                  'green' => AppColors.greenKMK,
                                  _ => AppColors.greyKMK,
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Target
                      Expanded(
                        child: Column(
                          spacing: 8.h,
                          children: [
                            Text(
                              'Target',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.blackKMK,
                              ),
                            ),
                            Text(
                              widget.group.target,
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.blackKMK,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 15.h),
                if (isDetailsAppeared) ...[
                  SizedBox(height: 5.h),
                  _buildDetails(widget.group.detail),
                  SizedBox(height: 20.h),
                ],
                if (widget.group.detail is! List) ...[
                  ViewDetailsButtonWidget(
                    isButtonPressed: isDetailsAppeared,
                    onPressed: () {
                      setState(() {
                        isDetailsAppeared = !isDetailsAppeared;
                      });
                    },
                  ),
                  SizedBox(height: 10.h),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetails(Object? detail) {
    if (detail is InjuryIllnessDetailEntity) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        child: Column(
          spacing: 15.h,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Number of Accidents',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blackKMK,
                  ),
                ),
                Text(
                  detail.total,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackKMK,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Minor',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blackKMK,
                  ),
                ),
                Text(
                  detail.minor,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackKMK,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Medium',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blackKMK,
                  ),
                ),
                Text(
                  detail.medium,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackKMK,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Serious',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blackKMK,
                  ),
                ),
                Text(
                  detail.serious,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackKMK,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Number of Employee',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blackKMK,
                  ),
                ),
                Text(
                  NumberUtil.formatWithThousandsAndDecimal(
                    detail.totalEmployee,
                  ),
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackKMK,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    } else if (detail is LtirDetailEntity) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        child: Column(
          spacing: 15.h,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Number of Accidents',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blackKMK,
                  ),
                ),
                Text(
                  detail.total,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackKMK,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Medium',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blackKMK,
                  ),
                ),
                Text(
                  detail.medium,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackKMK,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Serious',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blackKMK,
                  ),
                ),
                Text(
                  detail.serious,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackKMK,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Working Hours',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blackKMK,
                  ),
                ),
                Text(
                  NumberUtil.formatWithThousandsAndDecimal(
                    detail.totalWorkingHours,
                  ),
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackKMK,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    } else if (detail is SafeMachineRateDetailEntity) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        child: Column(
          spacing: 15.h,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'All Machines',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blackKMK,
                  ),
                ),
                Text(
                  detail.allMachines,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackKMK,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Certified Machines',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blackKMK,
                  ),
                ),
                Text(
                  detail.certifiedMachines,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackKMK,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Non-Certified Machines',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blackKMK,
                  ),
                ),
                Text(
                  detail.nonCertifiedMachines,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackKMK,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    } else if (detail is SafetyFacilitatorRateDetailEntity) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        child: Column(
          spacing: 15.h,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Certified Safety Facilitator',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blackKMK,
                  ),
                ),
                Text(
                  detail.certifiedSafetyFacilitator,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackKMK,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Number of Employee',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blackKMK,
                  ),
                ),
                Text(
                  NumberUtil.formatWithThousandsAndDecimal(
                    detail.totalEmployee,
                  ),
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackKMK,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }
    return const SizedBox();
  }
}
