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

  Color _mapHeaderColor(BuildContext context) {
    final colors = <Color>[];

    settingRatioByBuildings.forEach((element) {
      final result = MapColorUtil.instance.mapColor(element.rate, threshold);
      colors.add(result);
    });

    final isAnyRed = colors.any((element) => element == context.colors.redKMK);
    final isAnyYellow = colors.any(
      (element) => element == context.colors.yellowKMK,
    );
    final isAnyGreen = colors.any(
      (element) => element == context.colors.greenKMK,
    );

    if (isAnyRed) {
      return context.colors.redKMK;
    } else if (isAnyYellow) {
      return context.colors.yellowKMK;
    } else if (isAnyGreen) {
      return context.colors.greenKMK;
    }

    return context.colors.greyKMK;
  }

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
            bucketColor: _mapHeaderColor(context),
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
