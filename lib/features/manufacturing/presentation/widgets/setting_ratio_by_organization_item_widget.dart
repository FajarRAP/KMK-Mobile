import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/utils/map_color_util.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../domain/entities/setting_ratio_by_organization_entity.dart';
import 'setting_ratio_building_item_widget.dart';

class SettingRatioByOrganizationItemWidget extends StatelessWidget {
  final String startDate;
  final String endDate;

  final String organizationId;
  final SettingRatioByOrganizationEntity settingRatioByOrganizations;
  final ThresholdEntity threshold;

  const SettingRatioByOrganizationItemWidget({
    super.key,
    required this.startDate,
    required this.endDate,
    required this.organizationId,
    required this.settingRatioByOrganizations,
    required this.threshold,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: AppColors.borderColor,
          width: 0.7.w,
        ),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 4),
            color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 50.r,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 35,
            padding: EdgeInsets.only(left: 12.w),
            decoration: BoxDecoration(
              color: MapColorUtil.mapColor(
                settingRatioByOrganizations.buildings.first.rate,
                threshold,
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8.r),
                topRight: Radius.circular(8.r),
              ),
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                organizationId,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          SizedBox(height: 10.h),
          ...List.generate(settingRatioByOrganizations.buildings.length,
              (index) {
            final settingRatio = settingRatioByOrganizations.buildings[index];

            return Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 10.w,
              ),
              child: SettingRatioBuildingItemWidget(
                building: settingRatio,
                onTap: () {
                  context.pushNamed('setting-ratio-detail', queryParameters: {
                    'orgId': organizationId,
                    'startDate': startDate,
                    'endDate': endDate,
                    'building': settingRatio.building,
                  });
                },
                threshold: threshold,
              ),
            );
          }),
        ],
      ),
    );
  }
}
