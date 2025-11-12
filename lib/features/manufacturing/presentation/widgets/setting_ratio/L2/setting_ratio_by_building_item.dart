import 'package:flutter/material.dart';

import '../../../../../../common/utils/map_color_util.dart';
import '../../../../../../core/configs/constants/constants.dart';
import '../../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../../dashboard/presentation/widgets/bucket_header.dart';
import '../../../../domain/entities/setting_ratio_by_building_entity.dart';
import 'setting_ratio_line_item.dart';

class SettingRatioByBuildingItem extends StatelessWidget {
  const SettingRatioByBuildingItem({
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
      decoration: context.cardDecoration.copyWith(
        borderRadius: BorderRadius.circular(8),
        boxShadow: BoxShadows.cardBoxShadow50,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          BucketHeader(
            title: '${organizationId} - ${building}',
            bucketColor: MapColorUtil.instance.mapColor(
              settingRatioByBuildings.first.rate,
              threshold,
            ),
          ),
          ListView.separated(
            itemBuilder: (context, index) => SettingRatioLineItem(
              settingRatioByBuilding: settingRatioByBuildings[index],
              threshold: threshold,
            ),
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemCount: settingRatioByBuildings.length,
            padding: const EdgeInsets.all(10),
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
          ),
        ],
      ),
    );
  }
}
