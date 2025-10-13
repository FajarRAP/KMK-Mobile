import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/utils/map_color_util.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/setting_ratio_by_building_entity.dart';
import 'setting_ratio_line_item_widget.dart';

class SettingRatioByBuildingItemWidget extends StatelessWidget {
  const SettingRatioByBuildingItemWidget({
    super.key,
    required this.organizationId,
    required this.building,
    required this.settingRatioByBuildings,
    required this.threshold,
  });

  final String organizationId, building;
  final List<SettingRatioByBuildingEntity> settingRatioByBuildings;
  final ThresholdEntity threshold;

  @override
  Widget build(BuildContext context) {
    return Container(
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
                settingRatioByBuildings.first.rate,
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
                '${organizationId} - ${building}',
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.02,
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(10.w, 0, 10.w, 10.h),
            child: Column(
              children: List.generate(settingRatioByBuildings.length, (index) {
                final settingRatioByBuilding = settingRatioByBuildings[index];

                return SettingRatioLineItemWidget(
                  settingRatioByBuilding: settingRatioByBuilding,
                  threshold: threshold,
                );
              }),
            ),
          )
        ],
      ),
    );
  }
}
