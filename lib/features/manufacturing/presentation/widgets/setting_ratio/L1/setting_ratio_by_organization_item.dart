import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../common/utils/map_color_util.dart';
import '../../../../../../core/configs/constants/constants.dart';
import '../../../../../../core/configs/router/app_router.dart';
import '../../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../../dashboard/presentation/widgets/bucket_header.dart';
import '../../../../domain/entities/setting_ratio_by_organization_entity.dart';
import 'setting_ratio_building_item.dart';

class SettingRatioByOrganizationItem extends StatelessWidget {
  const SettingRatioByOrganizationItem({
    super.key,
    required this.organizationId,
    required this.settingRatioByOrganization,
    required this.threshold,
  });

  final String organizationId;
  final SettingRatioByOrganizationEntity settingRatioByOrganization;
  final ThresholdEntity threshold;

  @override
  Widget build(BuildContext context) {
    final settingRatios = settingRatioByOrganization.buildings;

    return Container(
      decoration: context.cardDecoration.copyWith(
        borderRadius: BorderRadius.circular(8),
        boxShadow: BoxShadows.cardBoxShadow50,
      ),
      child: Column(
        children: [
          BucketHeader(
            title: organizationId,
            bucketColor: MapColorUtil.instance.mapColor(
              settingRatios.first.rate,
              threshold,
            ),
          ),
          const SizedBox(height: 10),
          ListView.separated(
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: SettingRatioBuildingItem(
                onTap: () => context.pushNamed(
                  settingRatioDetailRoute,
                  queryParameters: {
                    'orgId': organizationId,
                    'building': settingRatios[index].building,
                  },
                ),
                building: settingRatios[index],
                threshold: threshold,
              ),
            ),
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemCount: settingRatios.length,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
