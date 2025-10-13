import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/utils/map_color_util.dart';
import '../../../../core/configs/router/app_router.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/setting_ratio_by_organization_entity.dart';
import 'setting_ratio_building_item_widget.dart';

class SettingRatioByOrganizationItemWidget extends StatelessWidget {
  const SettingRatioByOrganizationItemWidget({
    super.key,
    required this.organizationId,
    required this.settingRatioByOrganizations,
    required this.threshold,
  });

  final String organizationId;
  final SettingRatioByOrganizationEntity settingRatioByOrganizations;
  final ThresholdEntity threshold;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: 10.h),
      decoration: BoxDecoration(
        color: context.colors.primaryBackgroundColor,
        border: Border.all(
          color: context.colors.borderColor,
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
                context,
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
                  context.pushNamed(settingRatioDetailRoute, queryParameters: {
                    'orgId': organizationId,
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
