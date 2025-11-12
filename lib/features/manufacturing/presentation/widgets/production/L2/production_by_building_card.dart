import 'package:flutter/material.dart';

import '../../../../../../common/utils/map_color_util.dart';
import '../../../../../../core/configs/constants/constants.dart';
import '../../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../../dashboard/presentation/widgets/bucket_header.dart';
import '../../../../domain/entities/production_by_building_entity.dart';
import 'production_by_building_card_item.dart';

class ProductionByBuildingCard extends StatelessWidget {
  const ProductionByBuildingCard({
    super.key,
    required this.organizationId,
    required this.building,
    required this.productionByBuildings,
    required this.threshold,
  });

  final String organizationId;
  final String building;
  final List<ProductionByBuildingEntity> productionByBuildings;
  final ThresholdEntity threshold;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: context.cardDecoration.copyWith(
        borderRadius: BorderRadius.circular(8),
        boxShadow: BoxShadows.cardBoxShadow50,
      ),
      child: Column(
        children: [
          BucketHeader(
            title: '$organizationId - $building',
            bucketColor: MapColorUtil.instance.mapColor(
              productionByBuildings.first.rate,
              threshold,
            ),
          ),
          ListView.separated(
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: ProductionByBuildingCardItem(
                productionByBuilding: productionByBuildings[index],
                threshold: threshold,
              ),
            ),
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemCount: productionByBuildings.length,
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
